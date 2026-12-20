#include "fmiservice.h"

#include <QNetworkRequest>
#include <QUrl>
#include <QUrlQuery>
#include <QXmlStreamReader>
#include <QSettings>
#include <QtGlobal>

#include <limits>

namespace {

double missingNumber()
{
    return std::numeric_limits<double>::quiet_NaN();
}

bool validNumber(double value)
{
    return !qIsNaN(value)
            && !qIsInf(value);
}

QString normalizedElementName(
        const QXmlStreamReader &reader)
{
    return reader.name().toString().toLower();
}

bool isParameterNameElement(
        const QString &name)
{
    return name == QLatin1String("parametername")
            || name == QLatin1String("parameter")
            || name == QLatin1String("name");
}

bool isParameterValueElement(
        const QString &name)
{
    return name == QLatin1String("parametervalue")
            || name == QLatin1String("value");
}

bool isTimeElement(
        const QString &name)
{
    return name == QLatin1String("time")
            || name == QLatin1String("phenomenontime")
            || name == QLatin1String("timeposition");
}

}

FmiService::FmiService(QObject *parent)
    : QObject(parent)
    , m_reply(0)
    , m_placeName(QStringLiteral("Jyväskylä"))
    , m_loading(false)
    , m_hasData(false)
    , m_hasError(false)
    , m_temperature(missingNumber())
    , m_cloudCover(missingNumber())
    , m_windSpeed(missingNumber())
    , m_precipitation(missingNumber())
    , m_weatherSymbol(-1)
{
    QSettings settings;

    const QString savedPlace =
            settings.value(
                QStringLiteral("weather/placeName"),
                QStringLiteral("Jyväskylä")
            ).toString().trimmed();

    if (!savedPlace.isEmpty()) {
        m_placeName = savedPlace;
    }
}

QString FmiService::placeName() const
{
    return m_placeName;
}

void FmiService::setPlaceName(
        const QString &placeName)
{
    const QString normalized =
            normalizedPlaceName(placeName);

    if (normalized.isEmpty()
            || normalized == m_placeName) {
        return;
    }

    m_placeName = normalized;

    QSettings settings;
    settings.setValue(
                QStringLiteral("weather/placeName"),
                m_placeName
            );

    emit placeNameChanged();
}

bool FmiService::loading() const
{
    return m_loading;
}

bool FmiService::hasData() const
{
    return m_hasData;
}

bool FmiService::hasError() const
{
    return m_hasError;
}

QString FmiService::errorText() const
{
    return m_errorText;
}

double FmiService::temperature() const
{
    return m_temperature;
}

double FmiService::cloudCover() const
{
    return m_cloudCover;
}

double FmiService::windSpeed() const
{
    return m_windSpeed;
}

double FmiService::precipitation() const
{
    return m_precipitation;
}

int FmiService::weatherSymbol() const
{
    return m_weatherSymbol;
}

QString FmiService::observationTime() const
{
    return m_observationTime;
}

QString FmiService::updatedText() const
{
    return m_updatedText;
}

QString FmiService::normalizedPlaceName(
        const QString &placeName) const
{
    QString normalized = placeName.trimmed();

    normalized.replace(
                QLatin1Char('\n'),
                QLatin1Char(' ')
            );

    normalized.replace(
                QLatin1Char('\r'),
                QLatin1Char(' ')
            );

    while (normalized.contains(
               QStringLiteral("  "))) {
        normalized.replace(
                    QStringLiteral("  "),
                    QStringLiteral(" ")
                );
    }

    return normalized;
}

void FmiService::setLoading(bool loading)
{
    if (m_loading == loading) {
        return;
    }

    m_loading = loading;
    emit loadingChanged();
}

void FmiService::setHasData(bool hasData)
{
    if (m_hasData == hasData) {
        return;
    }

    m_hasData = hasData;
    emit hasDataChanged();
}

void FmiService::setError(
        const QString &errorText)
{
    const bool newHasError =
            !errorText.trimmed().isEmpty();

    if (m_errorText != errorText) {
        m_errorText = errorText;
        emit errorTextChanged();
    }

    if (m_hasError != newHasError) {
        m_hasError = newHasError;
        emit hasErrorChanged();
    }
}

void FmiService::clearError()
{
    setError(QString());
}

void FmiService::resetValues()
{
    m_temperature = missingNumber();
    m_cloudCover = missingNumber();
    m_windSpeed = missingNumber();
    m_precipitation = missingNumber();
    m_weatherSymbol = -1;

    m_observationTime.clear();

    emit temperatureChanged();
    emit cloudCoverChanged();
    emit windSpeedChanged();
    emit precipitationChanged();
    emit weatherSymbolChanged();
    emit observationTimeChanged();

    setHasData(false);
}

void FmiService::refreshForPlace(
        const QString &placeName)
{
    setPlaceName(placeName);
    refresh();
}

void FmiService::refresh()
{
    if (m_loading) {
        return;
    }

    if (m_placeName.trimmed().isEmpty()) {
        setError(
                    tr("Paikkakuntaa ei ole valittu.")
                );

        emit refreshFinished(false);
        return;
    }

    if (m_reply) {
        m_reply->abort();
        m_reply->deleteLater();
        m_reply = 0;
    }

    clearError();
    resetValues();
    setLoading(true);

    QUrl url(
                QStringLiteral(
                    "https://opendata.fmi.fi/wfs"
                )
            );

    QUrlQuery query;

    query.addQueryItem(
                QStringLiteral("service"),
                QStringLiteral("WFS")
            );

    query.addQueryItem(
                QStringLiteral("version"),
                QStringLiteral("2.0.0")
            );

    query.addQueryItem(
                QStringLiteral("request"),
                QStringLiteral("getFeature")
            );

    /*
     * Simple-vastaus on helpompi käsitellä
     * mobiilisovelluksessa kuin multipointcoverage.
     */
    query.addQueryItem(
                QStringLiteral("storedquery_id"),
                QStringLiteral(
                    "fmi::forecast::harmonie::"
                    "surface::point::simple"
                )
            );

    query.addQueryItem(
                QStringLiteral("place"),
                m_placeName
            );

    query.addQueryItem(
                QStringLiteral("parameters"),
                QStringLiteral(
                    "Temperature,"
                    "TotalCloudCover,"
                    "WindSpeedMS,"
                    "Precipitation1h,"
                    "WeatherSymbol3"
                )
            );

    /*
     * Pyydetään tunnin välein oleva ennustedata.
     * Parseri valitsee ensimmäisen käyttökelpoisen arvon.
     */
    query.addQueryItem(
                QStringLiteral("timestep"),
                QStringLiteral("60")
            );

    url.setQuery(query);

    qDebug() << "FMI weather request:" << url;

    QNetworkRequest request(url);

    request.setRawHeader(
                "Accept",
                "application/xml,text/xml"
            );

    request.setRawHeader(
                "User-Agent",
                "SailAurora/0.2"
            );

    m_reply = m_networkManager.get(request);

    connect(
                m_reply,
                SIGNAL(finished()),
                this,
                SLOT(onReplyFinished())
            );
}

void FmiService::onReplyFinished()
{
    QNetworkReply *reply = m_reply;
    m_reply = 0;

    if (!reply) {
        setLoading(false);
        return;
    }

    const QNetworkReply::NetworkError networkError =
            reply->error();

    const int httpStatus =
            reply->attribute(
                QNetworkRequest::HttpStatusCodeAttribute
            ).toInt();

    const QByteArray responseData =
            reply->readAll();

    reply->deleteLater();

    if (networkError
            != QNetworkReply::NoError) {
        setLoading(false);
        setHasData(false);

        setError(
                    tr("Säätietojen haku epäonnistui: %1")
                    .arg(reply->errorString())
                );

        qWarning()
                << "FMI network error:"
                << networkError
                << httpStatus;

        emit refreshFinished(false);
        return;
    }

    if (httpStatus < 200
            || httpStatus >= 300) {
        setLoading(false);
        setHasData(false);

        setError(
                    tr("Sääpalvelu palautti HTTP-tilan %1.")
                    .arg(httpStatus)
                );

        qWarning()
                << "FMI HTTP error:"
                << httpStatus
                << responseData.left(500);

        emit refreshFinished(false);
        return;
    }

    const bool parseSuccess =
            parseForecastXml(responseData);

    setLoading(false);

    if (!parseSuccess) {
        setHasData(false);

        if (!m_hasError) {
            setError(
                        tr(
                            "Säätietoja ei löytynyt "
                            "paikkakunnalle %1."
                        ).arg(m_placeName)
                    );
        }

        qWarning()
                << "FMI response could not be parsed:"
                << responseData.left(1000);

        emit refreshFinished(false);
        return;
    }

    setHasData(true);
    clearError();

    m_updatedText =
            QDateTime::currentDateTime()
            .toString(
                QStringLiteral("dd.MM.yyyy hh:mm")
            );

    emit updatedTextChanged();
    emit refreshFinished(true);

    qDebug()
            << "FMI weather parsed:"
            << m_placeName
            << m_temperature
            << m_cloudCover
            << m_windSpeed
            << m_precipitation
            << m_weatherSymbol;
}

bool FmiService::parseForecastXml(
        const QByteArray &xmlData)
{
    QXmlStreamReader reader(xmlData);

    QString currentParameter;
    QString currentTime;

    bool temperatureFound = false;
    bool cloudCoverFound = false;
    bool windSpeedFound = false;
    bool precipitationFound = false;
    bool weatherSymbolFound = false;

    while (!reader.atEnd()) {
        reader.readNext();

        if (!reader.isStartElement()) {
            continue;
        }

        const QString elementName =
                normalizedElementName(reader);

        if (isParameterNameElement(
                    elementName)) {
            currentParameter =
                    reader.readElementText()
                    .trimmed();

            continue;
        }

        if (isTimeElement(elementName)) {
            const QString candidateTime =
                    reader.readElementText()
                    .trimmed();

            if (!candidateTime.isEmpty()) {
                currentTime = candidateTime;
            }

            continue;
        }

        if (!isParameterValueElement(
                    elementName)) {
            continue;
        }

        const QString valueText =
                reader.readElementText()
                .trimmed();

        bool conversionOk = false;

        const double value =
                valueText.toDouble(
                    &conversionOk
                );

        if (!conversionOk
                || !validNumber(value)) {
            currentParameter.clear();
            continue;
        }

        const QString parameter =
                currentParameter.toLower();

        if (!temperatureFound
                && parameter.contains(
                    QStringLiteral("temperature"))
                && !parameter.contains(
                    QStringLiteral("dewpoint"))) {
            m_temperature = value;
            temperatureFound = true;

            emit temperatureChanged();
        } else if (!cloudCoverFound
                   && (
                       parameter.contains(
                           QStringLiteral(
                               "totalcloudcover"
                           )
                       )
                       || parameter.contains(
                           QStringLiteral(
                               "cloudcover"
                           )
                       )
                   )) {
            m_cloudCover = value;
            cloudCoverFound = true;

            emit cloudCoverChanged();
        } else if (!windSpeedFound
                   && parameter.contains(
                       QStringLiteral("windspeed"))) {
            m_windSpeed = value;
            windSpeedFound = true;

            emit windSpeedChanged();
        } else if (!precipitationFound
                   && parameter.contains(
                       QStringLiteral(
                           "precipitation"
                       )
                   )) {
            m_precipitation = value;
            precipitationFound = true;

            emit precipitationChanged();
        } else if (!weatherSymbolFound
                   && parameter.contains(
                       QStringLiteral(
                           "weathersymbol"
                       )
                   )) {
            m_weatherSymbol =
                    qRound(value);

            weatherSymbolFound = true;

            emit weatherSymbolChanged();
        }

        if (m_observationTime.isEmpty()
                && !currentTime.isEmpty()) {
            m_observationTime = currentTime;
            emit observationTimeChanged();
        }

        currentParameter.clear();

        /*
         * Etusivulle tarvitaan ensisijaisesti lämpötila
         * ja pilvisyys. Kun molemmat löytyvät, vastaus
         * on jo käyttökelpoinen.
         */
        if (temperatureFound
                && cloudCoverFound
                && windSpeedFound
                && precipitationFound
                && weatherSymbolFound) {
            break;
        }
    }

    if (reader.hasError()) {
        setError(
                    tr("Sääpalvelun XML-vastaus oli virheellinen.")
                );

        qWarning()
                << "FMI XML error:"
                << reader.errorString();

        return false;
    }

    /*
     * Lämpötila yksin riittää siihen, että vastaus voidaan
     * hyväksyä. Kaikki paikat eivät välttämättä tarjoa
     * jokaista suuretta.
     */
    return temperatureFound
            || cloudCoverFound
            || windSpeedFound;
}

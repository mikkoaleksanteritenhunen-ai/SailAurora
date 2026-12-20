#ifndef FMISERVICE_H
#define FMISERVICE_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QDateTime>

class FmiService : public QObject
{
    Q_OBJECT

    Q_PROPERTY(QString placeName
               READ placeName
               WRITE setPlaceName
               NOTIFY placeNameChanged)

    Q_PROPERTY(bool loading
               READ loading
               NOTIFY loadingChanged)

    Q_PROPERTY(bool hasData
               READ hasData
               NOTIFY hasDataChanged)

    Q_PROPERTY(bool hasError
               READ hasError
               NOTIFY hasErrorChanged)

    Q_PROPERTY(QString errorText
               READ errorText
               NOTIFY errorTextChanged)

    Q_PROPERTY(double temperature
               READ temperature
               NOTIFY temperatureChanged)

    Q_PROPERTY(double cloudCover
               READ cloudCover
               NOTIFY cloudCoverChanged)

    Q_PROPERTY(double windSpeed
               READ windSpeed
               NOTIFY windSpeedChanged)

    Q_PROPERTY(double precipitation
               READ precipitation
               NOTIFY precipitationChanged)

    Q_PROPERTY(int weatherSymbol
               READ weatherSymbol
               NOTIFY weatherSymbolChanged)

    Q_PROPERTY(QString observationTime
               READ observationTime
               NOTIFY observationTimeChanged)

    Q_PROPERTY(QString updatedText
               READ updatedText
               NOTIFY updatedTextChanged)

public:
    explicit FmiService(QObject *parent = 0);

    QString placeName() const;
    void setPlaceName(const QString &placeName);

    bool loading() const;
    bool hasData() const;
    bool hasError() const;

    QString errorText() const;

    double temperature() const;
    double cloudCover() const;
    double windSpeed() const;
    double precipitation() const;

    int weatherSymbol() const;

    QString observationTime() const;
    QString updatedText() const;

    Q_INVOKABLE void refresh();
    Q_INVOKABLE void refreshForPlace(const QString &placeName);
    Q_INVOKABLE void clearError();

signals:
    void placeNameChanged();
    void loadingChanged();
    void hasDataChanged();
    void hasErrorChanged();
    void errorTextChanged();

    void temperatureChanged();
    void cloudCoverChanged();
    void windSpeedChanged();
    void precipitationChanged();
    void weatherSymbolChanged();

    void observationTimeChanged();
    void updatedTextChanged();

    void refreshFinished(bool success);

private slots:
    void onReplyFinished();

private:
    void setLoading(bool loading);
    void setHasData(bool hasData);
    void setError(const QString &errorText);
    void resetValues();

    bool parseForecastXml(const QByteArray &xmlData);

    QString normalizedPlaceName(
            const QString &placeName) const;

    QNetworkAccessManager m_networkManager;
    QNetworkReply *m_reply;

    QString m_placeName;

    bool m_loading;
    bool m_hasData;
    bool m_hasError;

    QString m_errorText;

    double m_temperature;
    double m_cloudCover;
    double m_windSpeed;
    double m_precipitation;

    int m_weatherSymbol;

    QString m_observationTime;
    QString m_updatedText;
};

#endif // FMISERVICE_H

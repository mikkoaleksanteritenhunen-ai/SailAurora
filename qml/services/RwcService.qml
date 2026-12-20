import QtQuick 2.6

QtObject {
    id: service

    /*
     * QML luo näille ominaisuuksille automaattisesti signaalit:
     *
     * loadingChanged
     * hasDataChanged
     * hasErrorChanged
     * errorTextChanged
     * updatedTextChanged
     * rIndexTextChanged
     * activityLevelTextChanged
     * forecastTextChanged
     *
     * Niitä ei saa määritellä erikseen signal-riveillä.
     */

    property bool loading: false
    property bool hasData: false
    property bool hasError: false

    property string errorText: ""
    property string updatedText: ""

    property string rIndexText: "–"
    property string activityLevelText: "–"
    property string forecastText: "–"

    property int pendingRequests: 0
    property int successfulRequests: 0

    /*
     * FMI RWC Finland -tietolähteet
     */

    property string rIndexUrl:
        "https://space.fmi.fi/MIRACLE/RWC/data/"
        + "r_index_latest_fi.json"

    property string activityUrl:
        "https://space.fmi.fi/MIRACLE/RWC/data/"
        + "RX_latest_fi.json"

    /*
     * Muuntaa yksittäisen JSON-arvon tekstiksi.
     */

    function valueToText(value) {
        if (value === null
                || value === undefined) {
            return ""
        }

        if (typeof value === "number") {
            if (Math.floor(value) === value) {
                return String(value)
            }

            return Number(value).toFixed(1)
        }

        if (typeof value === "string") {
            return String(value).trim()
        }

        if (typeof value === "boolean") {
            return value ? "true" : "false"
        }

        return ""
    }

    /*
     * Etsii arvon JSON-objektista annettujen avainsanojen avulla.
     */

    function findValue(object, keyWords, depth) {
        if (object === null
                || object === undefined
                || depth > 10) {
            return ""
        }

        if (typeof object !== "object") {
            return ""
        }

        var key
        var wordIndex

        for (key in object) {
            var lowerKey =
                    String(key).toLowerCase()

            var matches = false

            for (wordIndex = 0;
                 wordIndex < keyWords.length;
                 wordIndex++) {
                var searchWord =
                        String(
                            keyWords[wordIndex]
                        ).toLowerCase()

                if (lowerKey.indexOf(searchWord) >= 0) {
                    matches = true
                    break
                }
            }

            if (matches) {
                var directValue =
                        valueToText(object[key])

                if (directValue.length > 0) {
                    return directValue
                }
            }
        }

        for (key in object) {
            if (object[key] !== null
                    && typeof object[key]
                       === "object") {
                var nestedValue =
                        findValue(
                            object[key],
                            keyWords,
                            depth + 1
                        )

                if (nestedValue.length > 0) {
                    return nestedValue
                }
            }
        }

        return ""
    }

    /*
     * Palauttaa ensimmäisen käyttökelpoisen yksittäisen arvon.
     * Tätä käytetään varmistuksena, jos JSON-kentän nimi muuttuu.
     */

    function firstScalarValue(object, depth) {
        if (object === null
                || object === undefined
                || depth > 10) {
            return ""
        }

        if (typeof object !== "object") {
            return valueToText(object)
        }

        var key

        for (key in object) {
            var directValue =
                    valueToText(object[key])

            if (directValue.length > 0) {
                return directValue
            }
        }

        for (key in object) {
            if (object[key] !== null
                    && typeof object[key]
                       === "object") {
                var nestedValue =
                        firstScalarValue(
                            object[key],
                            depth + 1
                        )

                if (nestedValue.length > 0) {
                    return nestedValue
                }
            }
        }

        return ""
    }

    /*
     * R-indeksin käsittely.
     */

    function parseRIndex(data) {
        console.log(
                    "RWC R-indeksin vastaus vastaanotettu"
                )

        var value = findValue(
                    data,
                    [
                        "r_index",
                        "r-index",
                        "rindex",
                        "rvalue",
                        "index",
                        "arvo",
                        "value"
                    ],
                    0
                )

        if (value.length === 0) {
            value = firstScalarValue(data, 0)
        }

        if (value.length > 0) {
            rIndexText = value
            successfulRequests++

            console.log(
                        "RWC R-indeksi:",
                        rIndexText
                    )
        } else {
            console.warn(
                        "R-indeksiä ei löytynyt "
                        + "JSON-vastauksesta"
                    )
        }
    }

    /*
     * Aktiivisuustietojen käsittely.
     */

    function parseActivity(data) {
        console.log(
                    "RWC aktiivisuusvastaus vastaanotettu"
                )

        var level = findValue(
                    data,
                    [
                        "activity",
                        "aktiivisuus",
                        "level",
                        "taso",
                        "rx",
                        "observed",
                        "havainto",
                        "current",
                        "nykyinen"
                    ],
                    0
                )

        var forecast = findValue(
                    data,
                    [
                        "forecast",
                        "ennuste",
                        "prediction",
                        "predicted",
                        "next"
                    ],
                    0
                )

        if (level.length === 0) {
            level = firstScalarValue(data, 0)
        }

        if (level.length > 0) {
            activityLevelText = level
            successfulRequests++

            console.log(
                        "RWC aktiivisuustaso:",
                        activityLevelText
                    )
        } else {
            console.warn(
                        "Aktiivisuustasoa ei löytynyt "
                        + "JSON-vastauksesta"
                    )
        }

        if (forecast.length > 0) {
            forecastText = forecast

            console.log(
                        "RWC ennuste:",
                        forecastText
                    )
        }
    }

    /*
     * Yhden verkkopyynnön valmistuminen.
     */

    function finishRequest() {
        pendingRequests--

        if (pendingRequests > 0) {
            return
        }

        pendingRequests = 0
        loading = false

        hasData =
                rIndexText !== "–"
                || activityLevelText !== "–"
                || forecastText !== "–"

        updatedText = Qt.formatDateTime(
                    new Date(),
                    "dd.MM.yyyy hh:mm"
                )

        if (!hasData && !hasError) {
            hasError = true

            errorText = qsTr(
                        "Palvelu vastasi, mutta "
                        + "käyttökelpoisia tietoja ei löytynyt."
                    )
        }

        console.log(
                    "RWC-päivitys valmis. "
                    + "Dataa:",
                    hasData,
                    "Virhe:",
                    hasError
                )
    }

    /*
     * HTTP GET -pyyntö.
     */

    function sendRequest(
            url,
            responseHandler) {
        var request = new XMLHttpRequest()

        request.onreadystatechange = function() {
            if (request.readyState
                    !== XMLHttpRequest.DONE) {
                return
            }

            console.log(
                        "RWC HTTP-vastaus:",
                        request.status,
                        url
                    )

            if (request.status >= 200
                    && request.status < 300) {
                try {
                    var parsedData =
                            JSON.parse(
                                request.responseText
                            )

                    responseHandler(parsedData)
                } catch (error) {
                    hasError = true

                    errorText = qsTr(
                                "Palvelun JSON-vastausta "
                                + "ei voitu tulkita."
                            )

                    console.warn(
                                "RWC JSON -virhe:",
                                error,
                                request.responseText
                            )
                }
            } else {
                hasError = true

                if (request.status === 0) {
                    errorText = qsTr(
                                "Palveluun ei saatu yhteyttä. "
                                + "Tarkista verkkoyhteys."
                            )
                } else {
                    errorText = qsTr(
                                "Tietoja ei voitu hakea. "
                                + "HTTP-tila: %1"
                            ).arg(
                                request.status
                            )
                }

                console.warn(
                            "RWC-pyyntö epäonnistui:",
                            url,
                            request.status
                        )
            }

            finishRequest()
        }

        request.onerror = function() {
            console.warn(
                        "RWC-verkkovirhe:",
                        url
                    )
        }

        var separator =
                url.indexOf("?") >= 0
                ? "&"
                : "?"

        var requestUrl =
                url
                + separator
                + "t="
                + new Date().getTime()

        console.log(
                    "RWC-pyyntö lähetetään:",
                    requestUrl
                )

        request.open(
                    "GET",
                    requestUrl,
                    true
                )

        request.setRequestHeader(
                    "Accept",
                    "application/json"
                )

        request.send()
    }

    /*
     * Julkinen päivitysfunktio.
     */

    function refresh() {
        if (loading) {
            console.log(
                        "RWC-päivitys on jo käynnissä"
                    )
            return
        }

        console.log(
                    "RWC-tietojen päivitys aloitetaan"
                )

        loading = true
        hasData = false
        hasError = false

        errorText = ""
        updatedText = ""

        rIndexText = "–"
        activityLevelText = "–"
        forecastText = "–"

        pendingRequests = 2
        successfulRequests = 0

        sendRequest(
                    rIndexUrl,
                    parseRIndex
                )

        sendRequest(
                    activityUrl,
                    parseActivity
                )
    }
}

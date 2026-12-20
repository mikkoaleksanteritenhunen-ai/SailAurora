import QtQuick 2.6
import Sailfish.Silica 1.0

CoverBackground {
    id: coverPage

    /*
     * RwcService annetaan harbour-sailaurora.qml-tiedostosta.
     */

    property var rwcService: null

    readonly property color nightBlueColor: "#07111F"
    readonly property color cardBlueColor: "#0E1B2D"
    readonly property color borderColor: "#29445F"

    readonly property color auroraGreenColor: "#55E0A3"
    readonly property color auroraBlueColor: "#57C1E8"
    readonly property color auroraPurpleColor: "#8A5CFF"

    readonly property color warningColor: "#FFD166"
    readonly property color errorColor: "#FF6B7A"

    readonly property color primaryTextColor: "#FFFFFF"
    readonly property color secondaryTextColor: "#B7C5D8"

    /*
     * Yleiset tarkistukset
     */

    function valueIsNumber(value) {
        return value !== null
                && value !== undefined
                && value !== ""
                && !isNaN(Number(value))
                && isFinite(Number(value))
    }

    function rwcAvailable() {
        return rwcService !== null
                && rwcService !== undefined
                && rwcService.hasData
    }

    function kpAvailable() {
        return noaaService.hasData
                && valueIsNumber(
                    noaaService.kpIndex
                )
    }

    function weatherAvailable() {
        return fmiService.hasData
                && valueIsNumber(
                    fmiService.temperature
                )
                && valueIsNumber(
                    fmiService.cloudCover
                )
    }

    /*
     * Muotoillut arvot
     */

    function formattedRIndex() {
        if (!rwcAvailable()
                || rwcService.rIndexText === ""
                || rwcService.rIndexText === "–") {
            return "–"
        }

        return rwcService.rIndexText
    }

    function formattedKp() {
        if (!kpAvailable()) {
            return "–"
        }

        return Number(
                    noaaService.kpIndex
                ).toFixed(1)
    }

    function formattedTemperature() {
        if (!weatherAvailable()) {
            return "–"
        }

        return Number(
                    fmiService.temperature
                ).toFixed(1) + " °C"
    }

    function formattedCloudCover() {
        if (!weatherAvailable()) {
            return "–"
        }

        return Math.round(
                    Number(
                        fmiService.cloudCover
                    )
                ) + " %"
    }

    function placeName() {
        if (fmiService.placeName
                && fmiService.placeName.length > 0) {
            return fmiService.placeName
        }

        return qsTr("Suomi")
    }

    /*
     * Aktiivisuuden tulkinta
     */

    function normalizedActivityLevel() {
        if (!rwcAvailable()) {
            return ""
        }

        return String(
                    rwcService.activityLevelText
                    || ""
                ).toLowerCase()
    }

    function activitySeverity() {
        var level = normalizedActivityLevel()

        if (level.indexOf("erittäin") >= 0
                || level.indexOf("hyvin korkea") >= 0
                || level.indexOf("extreme") >= 0
                || level.indexOf("very high") >= 0) {
            return 4
        }

        if (level.indexOf("voimakas") >= 0
                || level.indexOf("korkea") >= 0
                || level.indexOf("strong") >= 0
                || level.indexOf("high") >= 0) {
            return 3
        }

        if (level.indexOf("kohonnut") >= 0
                || level.indexOf("kohtalainen") >= 0
                || level.indexOf("elevated") >= 0
                || level.indexOf("moderate") >= 0) {
            return 2
        }

        if (level.indexOf("matala") >= 0
                || level.indexOf("vähäinen") >= 0
                || level.indexOf("rauhallinen") >= 0
                || level.indexOf("low") >= 0
                || level.indexOf("quiet") >= 0) {
            return 1
        }

        return 0
    }

    function activityColor() {
        if (rwcService
                && rwcService.hasError
                && !rwcService.hasData) {
            return errorColor
        }

        var severity = activitySeverity()

        if (severity >= 4) {
            return auroraPurpleColor
        }

        if (severity === 3) {
            return warningColor
        }

        if (severity === 2) {
            return auroraBlueColor
        }

        if (severity === 1) {
            return auroraGreenColor
        }

        return secondaryTextColor
    }

    function activityTitle() {
        if (!rwcService) {
            return qsTr("Ei avaruussäätietoja")
        }

        if (rwcService.loading) {
            return qsTr("Haetaan tietoja")
        }

        if (rwcService.hasError
                && !rwcService.hasData) {
            return qsTr("Tietoja ei saatu")
        }

        var severity = activitySeverity()

        if (severity >= 4) {
            return qsTr("Erittäin voimakas")
        }

        if (severity === 3) {
            return qsTr("Voimakas aktiivisuus")
        }

        if (severity === 2) {
            return qsTr("Kohonnut aktiivisuus")
        }

        if (severity === 1) {
            return qsTr("Rauhallinen avaruussää")
        }

        if (rwcAvailable()
                && rwcService.activityLevelText !== "–") {
            return rwcService.activityLevelText
        }

        return qsTr("Odotetaan tietoja")
    }

    /*
     * Kp-indeksin väri
     */

    function kpColor() {
        if (!kpAvailable()) {
            return secondaryTextColor
        }

        var kp = Number(noaaService.kpIndex)

        if (kp >= 7.0) {
            return auroraPurpleColor
        }

        if (kp >= 5.0) {
            return warningColor
        }

        if (kp >= 3.0) {
            return auroraBlueColor
        }

        return auroraGreenColor
    }

    /*
     * Paikallinen näkyvyysarvio
     */

    function visibilityTitle() {
        if (!weatherAvailable()) {
            return qsTr("Ei arvioitavissa")
        }

        var cloudCover =
                Number(fmiService.cloudCover)

        var severity = activitySeverity()

        if (cloudCover >= 90.0) {
            return qsTr("Erittäin heikko")
        }

        if (cloudCover >= 75.0) {
            return qsTr("Heikko")
        }

        if (severity >= 3
                && cloudCover <= 35.0) {
            return qsTr("Erittäin hyvä")
        }

        if (severity >= 2
                && cloudCover <= 55.0) {
            return qsTr("Hyvä")
        }

        if (severity >= 2
                && cloudCover <= 75.0) {
            return qsTr("Kohtalainen")
        }

        if (cloudCover <= 40.0) {
            return qsTr("Kohtalainen")
        }

        return qsTr("Heikko")
    }

    function visibilityColor() {
        var title = visibilityTitle()

        if (title === qsTr("Erittäin hyvä")) {
            return auroraGreenColor
        }

        if (title === qsTr("Hyvä")) {
            return auroraBlueColor
        }

        if (title === qsTr("Kohtalainen")) {
            return warningColor
        }

        if (title === qsTr("Heikko")
                || title === qsTr("Erittäin heikko")) {
            return errorColor
        }

        return secondaryTextColor
    }

    /*
     * Päivitysaika
     */

    function shortUpdateTime() {
        if (rwcService
                && rwcService.updatedText
                && rwcService.updatedText.length > 0) {
            var updateText =
                    String(rwcService.updatedText)

            if (updateText.length >= 5) {
                return updateText.slice(-5)
            }

            return updateText
        }

        if (fmiService.updatedText
                && fmiService.updatedText.length > 0) {
            var weatherUpdateText =
                    String(fmiService.updatedText)

            if (weatherUpdateText.length >= 5) {
                return weatherUpdateText.slice(-5)
            }

            return weatherUpdateText
        }

        return "–"
    }

    /*
     * Päivitä kaikki palvelut
     */

    function refreshAll() {
        if (rwcService
                && !rwcService.loading) {
            rwcService.refresh()
        }

        if (!noaaService.loading) {
            noaaService.refresh()
        }

        if (!fmiService.loading) {
            fmiService.refresh()
        }
    }

    /*
     * Tausta
     */

    Rectangle {
        anchors.fill: parent
        color: coverPage.nightBlueColor

        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
            }

            height: Theme.paddingSmall
            color: coverPage.activityColor()
        }
    }

    /*
     * Coverin sisältö
     */

    Column {
        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            bottom: coverActionList.top

            leftMargin: Theme.paddingMedium
            rightMargin: Theme.paddingMedium
            topMargin: Theme.paddingMedium
            bottomMargin: Theme.paddingSmall
        }

        spacing: Theme.paddingSmall

        /*
         * Sovelluksen nimi
         */

        Label {
            width: parent.width

            text: "Sail Aurora"

            color: coverPage.auroraGreenColor

            font.pixelSize: Theme.fontSizeMedium
            font.bold: true

            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
        }

        Label {
            width: parent.width

            text: coverPage.placeName()

            color: coverPage.secondaryTextColor

            font.pixelSize: Theme.fontSizeExtraSmall

            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
        }

        /*
         * Pääarvo
         */

        Item {
            width: parent.width
            height: Theme.paddingSmall
        }

        Label {
            width: parent.width

            text:
                "R "
                + coverPage.formattedRIndex()

            color: coverPage.activityColor()

            font.pixelSize: Theme.fontSizeHuge
            font.bold: true

            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
        }

        Label {
            width: parent.width

            text: coverPage.activityTitle()

            color: coverPage.primaryTextColor

            font.pixelSize: Theme.fontSizeSmall
            font.bold: true

            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
        }

        /*
         * Kp-indeksi
         */

        Label {
            width: parent.width

            text:
                "NOAA Kp "
                + coverPage.formattedKp()

            color: coverPage.kpColor()

            font.pixelSize: Theme.fontSizeSmall
            font.bold: true

            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
        }

        /*
         * Sää
         */

        Rectangle {
            width: parent.width
            height: 1
            color: coverPage.borderColor
        }

        Label {
            width: parent.width

            text:
                coverPage.formattedTemperature()
                + " · "
                + qsTr("Pilviä")
                + " "
                + coverPage.formattedCloudCover()

            color: coverPage.primaryTextColor

            font.pixelSize: Theme.fontSizeExtraSmall

            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
        }

        /*
         * Näkyvyysarvio
         */

        Label {
            width: parent.width

            text:
                qsTr("Näkyvyys")
                + ": "
                + coverPage.visibilityTitle()

            color: coverPage.visibilityColor()

            font.pixelSize: Theme.fontSizeSmall
            font.bold: true

            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
        }

        Label {
            width: parent.width

            text:
                qsTr("Päivitetty")
                + " "
                + coverPage.shortUpdateTime()

            color: coverPage.secondaryTextColor

            font.pixelSize: Theme.fontSizeExtraSmall

            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
        }

        BusyIndicator {
            anchors.horizontalCenter:
                parent.horizontalCenter

            running:
                (
                    coverPage.rwcService
                    && coverPage.rwcService.loading
                )
                || noaaService.loading
                || fmiService.loading

            size: BusyIndicatorSize.Small
        }
    }

    /*
     * Cover-toiminto
     */

    CoverActionList {
        id: coverActionList

        enabled:
            !noaaService.loading
            && !fmiService.loading
            && (
                !coverPage.rwcService
                || !coverPage.rwcService.loading
            )

        CoverAction {
            iconSource:
                "image://theme/icon-cover-refresh"

            onTriggered: {
                coverPage.refreshAll()
            }
        }
    }
}

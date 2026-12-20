import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: homePage

    allowedOrientations: Orientation.All

    /*
     * RWC-palvelu annetaan harbour-sailaurora.qml-tiedostosta.
     * HomePage ei luo omaa RwcService-oliota.
     */

    property var rwcService: null
    property date lastUpdateTime: new Date(0)

    readonly property string placeName:
        fmiService.placeName
        && fmiService.placeName.length > 0
        ? fmiService.placeName
        : "Jyväskylä"

    readonly property color nightBlueColor: "#07111F"
    readonly property color cardBlueColor: "#0E1B2D"
    readonly property color cardHighlightColor: "#14283D"
    readonly property color borderColor: "#29445F"

    readonly property color auroraGreenColor: "#55E0A3"
    readonly property color auroraBlueColor: "#57C1E8"
    readonly property color auroraPurpleColor: "#8A5CFF"

    readonly property color warningColor: "#FFD166"
    readonly property color errorColor: "#FF6B7A"

    readonly property color primaryTextColor: "#FFFFFF"
    readonly property color secondaryTextColor: "#B7C5D8"

    /*
     * Palvelukorttien tiedot.
     */

    ListModel {
        id: serviceModel

        ListElement {
            serviceKey: "spaceWeatherCentre"
            pageFile: "AvaruussaakeskusPage.qml"
            iconPath: "image://theme/icon-m-about"
            fallbackSymbol: "A"
            accentType: 0
        }

        ListElement {
            serviceKey: "aurora"
            pageFile: "AuroraPage.qml"
            iconPath: "image://theme/icon-m-favorite"
            fallbackSymbol: "R"
            accentType: 1
        }

        ListElement {
            serviceKey: "cameras"
            pageFile: "RevontulikameratPage.qml"
            iconPath: "image://theme/icon-m-camera"
            fallbackSymbol: "K"
            accentType: 2
        }

        ListElement {
            serviceKey: "finland"
            pageFile: "AvaruussaaSuomessaPage.qml"
            iconPath: "image://theme/icon-m-location"
            fallbackSymbol: "S"
            accentType: 3
        }
    }

    /*
     * Navigointi
     */

    function openPage(fileName) {
        var pageUrl =
                Qt.resolvedUrl(fileName)

        if (!pageUrl
                || String(pageUrl).length === 0) {
            console.warn(
                        "Sivun osoitetta ei voitu muodostaa:",
                        fileName
                    )
            return
        }

        console.log(
                    "Etusivu avaa sivun:",
                    pageUrl
                )

        pageStack.push(pageUrl)
    }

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
    }

    function activityAvailable() {
        return rwcAvailable()
                && rwcService.hasData
                && rwcService.activityLevelText
                   !== "–"
                && rwcService
                   .activityLevelText.length > 0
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

    function kpAvailable() {
        return noaaService.hasData
                && valueIsNumber(
                    noaaService.kpIndex
                )
    }

    function anyServiceLoading() {
        return (
                    rwcAvailable()
                    && rwcService.loading
                )
                || fmiService.loading
                || noaaService.loading
    }

    /*
     * Muotoillut arvot
     */

    function formattedRIndex() {
        if (!rwcAvailable()
                || !rwcService.hasData
                || !rwcService.rIndexText
                || rwcService.rIndexText === "–") {
            return "–"
        }

        return rwcService.rIndexText
    }

    function formattedTemperature() {
        if (!weatherAvailable()) {
            return "–"
        }

        return Number(
                    fmiService.temperature
                ).toFixed(1)
                + " °C"
    }

    function formattedCloudCover() {
        if (!weatherAvailable()) {
            return "–"
        }

        return Math.round(
                    Number(
                        fmiService.cloudCover
                    )
                )
                + " %"
    }

    function formattedKp() {
        if (!kpAvailable()) {
            return "–"
        }

        return Number(
                    noaaService.kpIndex
                ).toFixed(1)
    }

    function formattedUpdateTime() {
        if (fmiService.updatedText
                && fmiService.updatedText.length > 0) {
            return fmiService.updatedText
        }

        if (rwcAvailable()
                && rwcService.updatedText
                && rwcService.updatedText.length > 0) {
            return rwcService.updatedText
        }

        if (!lastUpdateTime
                || lastUpdateTime.getTime() === 0) {
            return qsTr(
                        "Ei vielä päivitetty"
                    )
        }

        return Qt.formatDateTime(
                    lastUpdateTime,
                    "dd.MM.yyyy hh:mm"
                )
    }

    /*
     * Säätilan tulkinta
     */

    function weatherDescription() {
        if (!fmiService.hasData
                || !valueIsNumber(
                    fmiService.weatherSymbol
                )) {
            return qsTr(
                        "Säätietoa ei ole saatavilla"
                    )
        }

        var symbol =
                Number(
                    fmiService.weatherSymbol
                )

        if (symbol === 1) {
            return qsTr("Selkeää")
        }

        if (symbol === 2) {
            return qsTr("Puolipilvistä")
        }

        if (symbol === 3) {
            return qsTr("Pilvistä")
        }

        if (symbol >= 21
                && symbol <= 27) {
            return qsTr("Sadetta")
        }

        if (symbol >= 31
                && symbol <= 37) {
            return qsTr("Lumisadetta")
        }

        if (symbol >= 41
                && symbol <= 47) {
            return qsTr("Sadekuuroja")
        }

        if (symbol >= 51
                && symbol <= 67) {
            return qsTr("Ukkosta")
        }

        return qsTr(
                    "Vaihtelevat olosuhteet"
                )
    }

    function weatherSymbolText() {
        if (!fmiService.hasData
                || !valueIsNumber(
                    fmiService.weatherSymbol
                )) {
            return "·"
        }

        var symbol =
                Number(
                    fmiService.weatherSymbol
                )

        if (symbol === 1) {
            return "☀"
        }

        if (symbol === 2) {
            return "◐"
        }

        if (symbol === 3) {
            return "☁"
        }

        if (symbol >= 21
                && symbol <= 27) {
            return "☂"
        }

        if (symbol >= 31
                && symbol <= 37) {
            return "❄"
        }

        if (symbol >= 41
                && symbol <= 47) {
            return "☂"
        }

        if (symbol >= 51
                && symbol <= 67) {
            return "ϟ"
        }

        return "·"
    }

    /*
     * RWC-aktiivisuuden tulkinta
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
        var level =
                normalizedActivityLevel()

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
        if (!rwcAvailable()) {
            return secondaryTextColor
        }

        if (rwcService.hasError
                && !rwcService.hasData) {
            return errorColor
        }

        var severity =
                activitySeverity()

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
        if (!rwcAvailable()) {
            return qsTr(
                        "Avaruussääpalvelu ei ole käytettävissä"
                    )
        }

        if (rwcService.loading) {
            return qsTr(
                        "Haetaan avaruussäätietoja"
                    )
        }

        if (rwcService.hasError
                && !rwcService.hasData) {
            return qsTr(
                        "Avaruussäätietoja ei saatu"
                    )
        }

        if (!activityAvailable()) {
            return qsTr(
                        "Aktiivisuustasoa ei ole saatavilla"
                    )
        }

        var severity =
                activitySeverity()

        if (severity >= 4) {
            return qsTr(
                        "Erittäin voimakas aktiivisuus"
                    )
        }

        if (severity === 3) {
            return qsTr(
                        "Voimakas aktiivisuus"
                    )
        }

        if (severity === 2) {
            return qsTr(
                        "Kohonnut aktiivisuus"
                    )
        }

        if (severity === 1) {
            return qsTr(
                        "Rauhallinen avaruussää"
                    )
        }

        return rwcService.activityLevelText
    }

    function activityDescription() {
        if (!rwcAvailable()) {
            return qsTr(
                        "Avaruussääpalvelua ei voitu alustaa."
                    )
        }

        if (rwcService.loading) {
            return qsTr(
                        "Odotetaan Avaruussääkeskuksen "
                        + "ajantasaisia havaintoja."
                    )
        }

        if (rwcService.hasError
                && !rwcService.hasData) {
            return rwcService.errorText
        }

        var severity =
                activitySeverity()

        if (severity >= 4) {
            return qsTr(
                        "Avaruussää on erittäin aktiivinen. "
                        + "Revontulet voivat näkyä tavallista "
                        + "laajemmalla alueella."
                    )
        }

        if (severity === 3) {
            return qsTr(
                        "Avaruussää on voimakkaasti aktiivinen. "
                        + "Revontulien mahdollisuus on "
                        + "selvästi kohonnut."
                    )
        }

        if (severity === 2) {
            return qsTr(
                        "Avaruussää on tavallista aktiivisempi. "
                        + "Tarkista paikallinen pilvisyys "
                        + "ennen havaintoa."
                    )
        }

        if (severity === 1) {
            return qsTr(
                        "Aktiivisuus on tällä hetkellä vähäistä. "
                        + "Revontulien mahdollisuus on melko pieni."
                    )
        }

        return qsTr(
                    "Aktiivisuustasoa ei voida vielä tulkita."
                )
    }

    /*
     * Kp-indeksin väri
     */

    function kpColor() {
        if (!kpAvailable()) {
            return secondaryTextColor
        }

        var kp =
                Number(
                    noaaService.kpIndex
                )

        if (kp >= 7.0) {
            return errorColor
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
     * Näkyvyysarvio
     */

    function visibilityLevel() {
        if (!weatherAvailable()) {
            return 0
        }

        var cloudCover =
                Number(
                    fmiService.cloudCover
                )

        var severity =
                activitySeverity()

        if (cloudCover >= 90.0) {
            return 1
        }

        if (cloudCover >= 75.0) {
            return 2
        }

        if (severity >= 3
                && cloudCover <= 35.0) {
            return 5
        }

        if (severity >= 2
                && cloudCover <= 55.0) {
            return 4
        }

        if (severity >= 2
                && cloudCover <= 75.0) {
            return 3
        }

        if (cloudCover <= 40.0) {
            return 3
        }

        return 2
    }

    function visibilityTitle() {
        var level =
                visibilityLevel()

        if (level === 5) {
            return qsTr("Erittäin hyvä")
        }

        if (level === 4) {
            return qsTr("Hyvä")
        }

        if (level === 3) {
            return qsTr("Kohtalainen")
        }

        if (level === 2) {
            return qsTr("Heikko")
        }

        if (level === 1) {
            return qsTr("Erittäin heikko")
        }

        return qsTr("Ei arvioitavissa")
    }

    function visibilityColor() {
        var level =
                visibilityLevel()

        if (level === 5) {
            return auroraGreenColor
        }

        if (level === 4) {
            return auroraBlueColor
        }

        if (level === 3) {
            return warningColor
        }

        if (level === 2
                || level === 1) {
            return errorColor
        }

        return secondaryTextColor
    }

    function visibilityDescription() {
        if (!weatherAvailable()) {
            return qsTr(
                        "Paikallista lämpötila- ja "
                        + "pilvisyystietoa ei ole saatavilla."
                    )
        }

        var cloudCover =
                Number(
                    fmiService.cloudCover
                )

        var severity =
                activitySeverity()

        if (cloudCover >= 90.0) {
            return qsTr(
                        "Pilvipeite estää todennäköisesti "
                        + "taivaan havainnoinnin."
                    )
        }

        if (severity >= 3
                && cloudCover <= 35.0) {
            return qsTr(
                        "Aktiivinen avaruussää ja vähäinen "
                        + "pilvisyys tukevat revontulihavaintoa."
                    )
        }

        if (severity >= 2
                && cloudCover <= 55.0) {
            return qsTr(
                        "Kohonnut avaruussää ja melko selkeä "
                        + "taivas tarjoavat hyvät olosuhteet."
                    )
        }

        if (severity >= 2
                && cloudCover <= 75.0) {
            return qsTr(
                        "Avaruussää on kohonnut, mutta "
                        + "pilvisyys voi haitata havaintoa."
                    )
        }

        if (cloudCover <= 40.0) {
            return qsTr(
                        "Taivas on melko selkeä, mutta "
                        + "avaruussään aktiivisuus on vähäistä."
                    )
        }

        return qsTr(
                    "Pilvisyys ja avaruussään tila eivät "
                    + "tällä hetkellä tue hyvää havaintoa."
                )
    }

    /*
     * Palvelukorttien tekstit ja värit.
     *
     * Kiinteät qsTr-merkkijonot päätyvät oikein
     * käännöstiedostoihin.
     */

    function serviceTitle(serviceKey) {
        if (serviceKey === "spaceWeatherCentre") {
            return qsTr("Avaruussääkeskus")
        }

        if (serviceKey === "aurora") {
            return qsTr("Revontulet")
        }

        if (serviceKey === "cameras") {
            return qsTr("Kamerat")
        }

        if (serviceKey === "finland") {
            return qsTr("Suomen havainnot")
        }

        return ""
    }

    function serviceDescription(serviceKey) {
        if (serviceKey === "spaceWeatherCentre") {
            return qsTr("Kartat ja havainnot")
        }

        if (serviceKey === "aurora") {
            return qsTr("Kp ja näkyvyys")
        }

        if (serviceKey === "cameras") {
            return qsTr("Taivas nyt")
        }

        if (serviceKey === "finland") {
            return qsTr("Avaruussää")
        }

        return ""
    }

    function serviceColor(accentType) {
        if (accentType === 0) {
            return auroraGreenColor
        }

        if (accentType === 1) {
            return auroraBlueColor
        }

        if (accentType === 2) {
            return warningColor
        }

        return auroraPurpleColor
    }

    /*
     * Päivitys
     */

    function refreshAll() {
        console.log(
                    "Etusivun tietojen päivitys aloitetaan"
                )

        if (rwcAvailable()
                && !rwcService.loading) {
            rwcService.refresh()
        }

        if (!fmiService.loading) {
            fmiService.refresh()
        }

        if (!noaaService.loading) {
            noaaService.refresh()
        }

        updateTimeTimer.restart()
    }

    Timer {
        id: updateTimeTimer

        interval: 1200
        repeat: false

        onTriggered: {
            homePage.lastUpdateTime =
                    new Date()

            console.log(
                        "Etusivun päivitysaika asetettu:",
                        homePage.formattedUpdateTime()
                    )
        }
    }

    Timer {
        interval: 5 * 60 * 1000
        repeat: true

        running:
            homePage.status
            === PageStatus.Active

        onTriggered: {
            homePage.refreshAll()
        }
    }

    /*
     * Tausta
     */

    Rectangle {
        anchors.fill: parent
        color: homePage.nightBlueColor

        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
            }

            height: Theme.paddingSmall
            color: homePage.auroraBlueColor
        }
    }

    /*
     * Sisältö
     */

    SilicaFlickable {
        id: flickable

        anchors.fill: parent

        contentHeight:
            contentColumn.height
            + Theme.paddingLarge

        clip: true

        PullDownMenu {
            MenuItem {
                text:
                    qsTr("Päivitä kaikki tiedot")

                enabled:
                    !homePage.anyServiceLoading()

                onClicked: {
                    homePage.refreshAll()
                }
            }

            MenuItem {
                text: qsTr("Avaruussääkeskus")

                onClicked: {
                    homePage.openPage(
                                "AvaruussaakeskusPage.qml"
                            )
                }
            }

            MenuItem {
                text: qsTr("Asetukset")

                onClicked: {
                    homePage.openPage(
                                "SettingsPage.qml"
                            )
                }
            }

            MenuItem {
                text:
                    qsTr("Tietoa Sail Aurorasta")

                onClicked: {
                    homePage.openPage(
                                "AboutPage.qml"
                            )
                }
            }
        }

        VerticalScrollDecorator {
            flickable: flickable
        }

        Column {
            id: contentColumn

            width: parent.width
            spacing: Theme.paddingLarge

            PageHeader {
                title: "Sail Aurora"
                description: homePage.placeName
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text:
                    qsTr("Päivitetty")
                    + ": "
                    + homePage.formattedUpdateTime()

                color:
                    homePage.secondaryTextColor

                font.pixelSize:
                    Theme.fontSizeExtraSmall

                horizontalAlignment:
                    Text.AlignHCenter

                wrapMode: Text.Wrap
            }

            /*
             * Avaruussää
             */

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    activityColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: homePage.cardBlueColor

                border.width: 1
                border.color:
                    homePage.activityColor()

                Rectangle {
                    anchors {
                        left: parent.left
                        top: parent.top
                        bottom: parent.bottom
                    }

                    width: Theme.paddingSmall
                    radius: Theme.paddingSmall

                    color:
                        homePage.activityColor()
                }

                Column {
                    id: activityColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text: qsTr("AVARUUSSÄÄ NYT")

                        color:
                            homePage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeExtraSmall

                        font.bold: true

                        horizontalAlignment:
                            Text.AlignHCenter
                    }

                    BusyIndicator {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        running:
                            homePage.rwcAvailable()
                            && rwcService.loading

                        size: BusyIndicatorSize.Medium
                    }

                    Label {
                        width: parent.width

                        text:
                            "R "
                            + homePage.formattedRIndex()

                        color:
                            homePage.activityColor()

                        font.pixelSize:
                            Theme.fontSizeHuge

                        font.bold: true

                        horizontalAlignment:
                            Text.AlignHCenter
                    }

                    Label {
                        width: parent.width

                        text:
                            homePage.activityTitle()

                        color:
                            homePage.primaryTextColor

                        font.pixelSize:
                            Theme.fontSizeLarge

                        font.bold: true

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text:
                            homePage
                            .activityDescription()

                        color:
                            homePage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: homePage.borderColor
                    }

                    Row {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        spacing: Theme.paddingLarge

                        Column {
                            spacing: Theme.paddingSmall

                            Label {
                                anchors.horizontalCenter:
                                    parent.horizontalCenter

                                text: qsTr("RWC-taso")

                                color:
                                    homePage
                                    .secondaryTextColor

                                font.pixelSize:
                                    Theme.fontSizeExtraSmall
                            }

                            Label {
                                anchors.horizontalCenter:
                                    parent.horizontalCenter

                                text:
                                    homePage.rwcAvailable()
                                    ? rwcService
                                      .activityLevelText
                                    : "–"

                                color:
                                    homePage.activityColor()

                                font.bold: true
                            }
                        }

                        Column {
                            spacing: Theme.paddingSmall

                            Label {
                                anchors.horizontalCenter:
                                    parent.horizontalCenter

                                text: qsTr("NOAA Kp")

                                color:
                                    homePage
                                    .secondaryTextColor

                                font.pixelSize:
                                    Theme.fontSizeExtraSmall
                            }

                            Label {
                                anchors.horizontalCenter:
                                    parent.horizontalCenter

                                text:
                                    homePage.formattedKp()

                                color:
                                    homePage.kpColor()

                                font.bold: true
                            }
                        }
                    }

                    Label {
                        width: parent.width

                        visible:
                            homePage.rwcAvailable()
                            && rwcService
                               .forecastText !== "–"
                            && rwcService
                               .forecastText.length > 0

                        text:
                            homePage.rwcAvailable()
                            ? qsTr("Ennuste")
                              + ": "
                              + rwcService.forecastText
                            : ""

                        color:
                            homePage.primaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }
                }
            }

            /*
             * Paikalliset olosuhteet
             */

            SectionHeader {
                text:
                    qsTr("Paikalliset olosuhteet")
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text:
                    homePage.weatherSymbolText()
                    + "  "
                    + homePage.placeName
                    + " · "
                    + homePage.weatherDescription()

                color:
                    homePage.auroraBlueColor

                font.pixelSize:
                    Theme.fontSizeMedium

                font.bold: true

                horizontalAlignment:
                    Text.AlignHCenter

                wrapMode: Text.Wrap
            }

            Row {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                spacing: Theme.paddingMedium

                Rectangle {
                    width:
                        (parent.width
                         - parent.spacing) / 2

                    height: Theme.itemSizeHuge

                    radius: Theme.paddingLarge
                    color:
                        homePage.cardHighlightColor

                    border.width: 1
                    border.color:
                        homePage.borderColor

                    Column {
                        anchors.centerIn: parent

                        width:
                            parent.width
                            - 2 * Theme.paddingMedium

                        spacing: Theme.paddingSmall

                        Label {
                            width: parent.width

                            text: qsTr("Lämpötila")

                            color:
                                homePage
                                .secondaryTextColor

                            font.pixelSize:
                                Theme.fontSizeExtraSmall

                            horizontalAlignment:
                                Text.AlignHCenter
                        }

                        Label {
                            width: parent.width

                            text:
                                homePage
                                .formattedTemperature()

                            color:
                                homePage.auroraBlueColor

                            font.pixelSize:
                                Theme.fontSizeLarge

                            font.bold: true

                            horizontalAlignment:
                                Text.AlignHCenter
                        }
                    }
                }

                Rectangle {
                    width:
                        (parent.width
                         - parent.spacing) / 2

                    height: Theme.itemSizeHuge

                    radius: Theme.paddingLarge
                    color:
                        homePage.cardHighlightColor

                    border.width: 1
                    border.color:
                        homePage.borderColor

                    Column {
                        anchors.centerIn: parent

                        width:
                            parent.width
                            - 2 * Theme.paddingMedium

                        spacing: Theme.paddingSmall

                        Label {
                            width: parent.width

                            text: qsTr("Pilvisyys")

                            color:
                                homePage
                                .secondaryTextColor

                            font.pixelSize:
                                Theme.fontSizeExtraSmall

                            horizontalAlignment:
                                Text.AlignHCenter
                        }

                        Label {
                            width: parent.width

                            text:
                                homePage
                                .formattedCloudCover()

                            color:
                                homePage
                                .auroraPurpleColor

                            font.pixelSize:
                                Theme.fontSizeLarge

                            font.bold: true

                            horizontalAlignment:
                                Text.AlignHCenter
                        }
                    }
                }
            }

            /*
             * Näkyvyysarvio
             */

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    visibilityColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: homePage.cardBlueColor

                border.width: 1
                border.color:
                    homePage.visibilityColor()

                Column {
                    id: visibilityColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text:
                            qsTr(
                                "PAIKALLINEN NÄKYVYYSARVIO"
                              )

                        color:
                            homePage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeExtraSmall

                        font.bold: true

                        horizontalAlignment:
                            Text.AlignHCenter
                    }

                    Label {
                        width: parent.width

                        text:
                            homePage.visibilityTitle()

                        color:
                            homePage.visibilityColor()

                        font.pixelSize:
                            Theme.fontSizeLarge

                        font.bold: true

                        horizontalAlignment:
                            Text.AlignHCenter
                    }

                    Label {
                        width: parent.width

                        text:
                            homePage
                            .visibilityDescription()

                        color:
                            homePage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text:
                            qsTr(
                                "Arvio perustuu avaruussään "
                                + "aktiivisuuteen ja pilvisyyteen. "
                                + "Arvio ei ole virallinen "
                                + "revontuliennuste."
                              )

                        color:
                            homePage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeExtraSmall

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }
                }
            }

            /*
             * Palvelut
             */

            SectionHeader {
                text: qsTr("Palvelut")
            }

            Grid {
                id: serviceGrid

                x: Theme.horizontalPageMargin

                width:
                    parent.width
                    - 2 * Theme.horizontalPageMargin

                columns: 2

                rowSpacing: Theme.paddingMedium
                columnSpacing: Theme.paddingMedium

                Repeater {
                    model: serviceModel

                    Rectangle {
                        width:
                            (
                                serviceGrid.width
                                - serviceGrid.columnSpacing
                            ) / 2

                        height:
                            Theme.itemSizeHuge * 1.35

                        radius: Theme.paddingLarge
                        color: homePage.cardBlueColor

                        border.width: 1

                        border.color:
                            homePage.serviceColor(
                                accentType
                            )

                        BackgroundItem {
                            anchors.fill: parent

                            onClicked: {
                                homePage.openPage(
                                            pageFile
                                        )
                            }

                            Column {
                                anchors.centerIn: parent

                                width:
                                    parent.width
                                    - 2 * Theme.paddingMedium

                                spacing: Theme.paddingSmall

                                Item {
                                    width: parent.width
                                    height:
                                        Theme.iconSizeMedium

                                    Image {
                                        id: serviceIcon

                                        anchors.centerIn: parent

                                        width:
                                            Theme.iconSizeMedium

                                        height:
                                            Theme.iconSizeMedium

                                        source: iconPath

                                        fillMode:
                                            Image.PreserveAspectFit

                                        smooth: true
                                    }

                                    Label {
                                        anchors.centerIn:
                                            parent

                                        visible:
                                            serviceIcon.status
                                            === Image.Error

                                        text: fallbackSymbol

                                        color:
                                            homePage.serviceColor(
                                                accentType
                                            )

                                        font.pixelSize:
                                            Theme.fontSizeLarge

                                        font.bold: true
                                    }
                                }

                                Label {
                                    width: parent.width

                                    text:
                                        homePage.serviceTitle(
                                            serviceKey
                                        )

                                    color:
                                        homePage.serviceColor(
                                            accentType
                                        )

                                    font.pixelSize:
                                        Theme.fontSizeSmall

                                    font.bold: true

                                    horizontalAlignment:
                                        Text.AlignHCenter

                                    wrapMode: Text.Wrap
                                }

                                Label {
                                    width: parent.width

                                    text:
                                        homePage
                                        .serviceDescription(
                                            serviceKey
                                        )

                                    color:
                                        homePage
                                        .secondaryTextColor

                                    font.pixelSize:
                                        Theme.fontSizeExtraSmall

                                    horizontalAlignment:
                                        Text.AlignHCenter

                                    wrapMode: Text.Wrap
                                }
                            }
                        }
                    }
                }
            }

            /*
             * Päivitys
             */

            BusyIndicator {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                running:
                    homePage.anyServiceLoading()

                size: BusyIndicatorSize.Medium
            }

            Button {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                text:
                    homePage.anyServiceLoading()
                    ? qsTr("Päivitetään...")
                    : qsTr("Päivitä kaikki tiedot")

                enabled:
                    !homePage.anyServiceLoading()

                onClicked: {
                    homePage.refreshAll()
                }
            }

            Item {
                width: 1
                height: Theme.paddingLarge
            }
        }
    }

    Component.onCompleted: {
        console.log(
                    "HomePage valmis. RWC-palvelu:",
                    rwcAvailable()
                    ? "käytettävissä"
                    : "puuttuu"
                )

        homePage.refreshAll()
    }
}

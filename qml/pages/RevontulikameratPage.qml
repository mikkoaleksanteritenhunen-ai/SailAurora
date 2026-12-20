import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: cameraPage

    allowedOrientations: Orientation.All

    property int refreshToken: 0
    property date lastUpdateTime: new Date(0)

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

    readonly property string cameraServiceUrl:
        "https://rwc-finland.fmi.fi/index.php/"
        + "revontulikameroiden-kuvat/"

    readonly property string fmiSpaceWeatherUrl:
        "https://www.ilmatieteenlaitos.fi/avaruussaa"

    /*
     * Kameratiedot perustuvat RWC Finlandin
     * Revontulikameroiden kuvat -sivuun.
     */

    ListModel {
        id: cameraModel

        ListElement {
            cameraName: "Kevo"
            cameraCode: "KEV"
            cameraCoordinates: "N 69° 45,6′ / E 27° 0,6′"
            cameraDescription: "Ilmatieteen laitoksen koko taivaan kamera"
            cameraMaintainer: "Ilmatieteen laitos"
            cameraImageUrl: "https://space.fmi.fi/MIRACLE/RWC/latest_KEV.jpg"
        }

        ListElement {
            cameraName: "Kilpisjärvi"
            cameraCode: "KIL"
            cameraCoordinates: "N 69° 1,8′ / E 20° 28,2′"
            cameraDescription: "Ilmatieteen laitoksen koko taivaan kamera"
            cameraMaintainer: "Ilmatieteen laitos"
            cameraImageUrl: "https://space.fmi.fi/MIRACLE/RWC/latest_KIL.jpg"
        }

        ListElement {
            cameraName: "Muonio"
            cameraCode: "MUO"
            cameraCoordinates: "N 68° 1,2′ / E 23° 31,8′"
            cameraDescription: "Ilmatieteen laitoksen koko taivaan kamera"
            cameraMaintainer: "Ilmatieteen laitos"
            cameraImageUrl: "https://space.fmi.fi/MIRACLE/RWC/latest_MUO.jpg"
        }

        ListElement {
            cameraName: "Nyrölä"
            cameraCode: "SIR"
            cameraCoordinates: "N 62° 20′ 33,2″ / E 25° 30′ 35,6″"
            cameraDescription: "Nyrölän observatorion taivaskamera"
            cameraMaintainer: "Jyväskylän Sirius ry"
            cameraImageUrl: "https://space.fmi.fi/MIRACLE/RWC/latest_SIR.jpg"
        }

        ListElement {
            cameraName: "Hankasalmi"
            cameraCode: "SIR-AllSky"
            cameraCoordinates: "N 62° 15′ 16″ / E 26° 35′ 59″"
            cameraDescription: "Hankasalmen observatorion koko taivaan kamera"
            cameraMaintainer: "Jyväskylän Sirius ry"
            cameraImageUrl: "https://space.fmi.fi/MIRACLE/RWC/latest_SIR_AllSky.jpg"
        }

        ListElement {
            cameraName: "Metsähovi"
            cameraCode: "HOV"
            cameraCoordinates: "N 60° 13′ 2,85″ / E 24° 23′ 34,9″"
            cameraDescription: "Metsähovin radiotutkimusaseman taivaskamera"
            cameraMaintainer: "Metsähovin radiotutkimusasema, Aalto-yliopisto"
            cameraImageUrl: "https://space.fmi.fi/MIRACLE/RWC/latest_HOV.jpg"
        }

        ListElement {
            cameraName: "Helsinki"
            cameraCode: "HEL"
            cameraCoordinates: "N 60° 12′ 13,68″ / E 24° 57′ 38,75″"
            cameraDescription: "Ilmatieteen laitoksen taivaskamera"
            cameraMaintainer: "Ilmatieteen laitos"
            cameraImageUrl: "https://space.fmi.fi/MIRACLE/RWC/latest_HEL.jpg"
        }
    }

    /*
     * Apufunktiot
     */

    function valueIsNumber(value) {
        return value !== null
                && value !== undefined
                && value !== ""
                && !isNaN(Number(value))
                && isFinite(Number(value))
    }

    function kpAvailable() {
        return noaaService.hasData
                && valueIsNumber(
                    noaaService.kpIndex
                )
    }

    function cloudCoverAvailable() {
        return fmiService.hasData
                && valueIsNumber(
                    fmiService.cloudCover
                )
    }

    function formattedKp() {
        if (!kpAvailable()) {
            return "–"
        }

        return Number(
                    noaaService.kpIndex
                ).toFixed(1)
    }

    function formattedCloudCover() {
        if (!cloudCoverAvailable()) {
            return "–"
        }

        return Math.round(
                    Number(
                        fmiService.cloudCover
                    )
                ) + " %"
    }

    function refreshedImageUrl(baseUrl) {
        if (!baseUrl
                || String(baseUrl).length === 0) {
            return ""
        }

        return String(baseUrl)
                + "?t="
                + cameraPage.refreshToken
    }

    function formattedUpdateTime() {
        if (!lastUpdateTime
                || lastUpdateTime.getTime() === 0) {
            return qsTr("Ei vielä päivitetty")
        }

        return Qt.formatDateTime(
                    lastUpdateTime,
                    "dd.MM.yyyy hh:mm"
                )
    }

    function activityColor() {
        if (!kpAvailable()) {
            return secondaryTextColor
        }

        var kp = Number(noaaService.kpIndex)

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

    function activityTitle() {
        if (!kpAvailable()) {
            return qsTr("Kp-tietoa ei ole saatavilla")
        }

        var kp = Number(noaaService.kpIndex)

        if (kp >= 7.0) {
            return qsTr(
                        "Erittäin voimakas aktiivisuus"
                    )
        }

        if (kp >= 5.0) {
            return qsTr(
                        "Voimakas aktiivisuus"
                    )
        }

        if (kp >= 3.0) {
            return qsTr(
                        "Revontulet ovat mahdollisia"
                    )
        }

        return qsTr(
                    "Geomagneettinen aktiivisuus on vähäistä"
                )
    }

    function observationTitle() {
        if (!kpAvailable()
                || !cloudCoverAvailable()) {
            return qsTr("Ei arvioitavissa")
        }

        var kp = Number(noaaService.kpIndex)
        var cloudCover =
                Number(fmiService.cloudCover)

        if (cloudCover >= 90.0) {
            return qsTr("Heikko")
        }

        if (kp >= 5.0
                && cloudCover <= 50.0) {
            return qsTr("Erittäin hyvä")
        }

        if (kp >= 3.0
                && cloudCover <= 65.0) {
            return qsTr("Hyvä")
        }

        if (cloudCover <= 50.0) {
            return qsTr("Kohtalainen")
        }

        return qsTr("Heikko")
    }

    function observationColor() {
        var title = observationTitle()

        if (title === qsTr("Erittäin hyvä")) {
            return auroraGreenColor
        }

        if (title === qsTr("Hyvä")) {
            return auroraBlueColor
        }

        if (title === qsTr("Kohtalainen")) {
            return warningColor
        }

        if (title === qsTr("Heikko")) {
            return errorColor
        }

        return secondaryTextColor
    }

    function observationDescription() {
        if (!kpAvailable()
                && !cloudCoverAvailable()) {
            return qsTr(
                        "Odotetaan Kp- ja pilvisyystietoja."
                    )
        }

        if (!kpAvailable()) {
            return qsTr(
                        "Pilvisyys on saatavilla, mutta "
                        + "Kp-indeksi puuttuu."
                    )
        }

        if (!cloudCoverAvailable()) {
            return qsTr(
                        "Kp-indeksi on saatavilla, mutta "
                        + "pilvisyystieto puuttuu."
                    )
        }

        var kp = Number(noaaService.kpIndex)
        var cloudCover =
                Number(fmiService.cloudCover)

        if (cloudCover >= 90.0) {
            return qsTr(
                        "Runsas pilvisyys estää todennäköisesti "
                        + "taivaan ja revontulien näkymisen."
                    )
        }

        if (kp >= 5.0
                && cloudCover <= 50.0) {
            return qsTr(
                        "Kamerakuvien tarkistaminen kannattaa. "
                        + "Aktiivisuus on voimakasta ja "
                        + "pilvisyys melko vähäistä."
                    )
        }

        if (kp >= 3.0
                && cloudCover <= 65.0) {
            return qsTr(
                        "Revontulia voi näkyä erityisesti "
                        + "Pohjois-Suomen kameroissa."
                    )
        }

        if (cloudCover <= 50.0) {
            return qsTr(
                        "Taivas on melko selkeä, mutta "
                        + "geomagneettinen aktiivisuus on vähäistä."
                    )
        }

        return qsTr(
                    "Pilvisyys ja geomagneettinen aktiivisuus "
                    + "eivät tällä hetkellä tue hyvää havaintoa."
                )
    }

    function openUrl(url) {
        var address =
                String(url || "").trim()

        if (address.length === 0) {
            return
        }

        Qt.openUrlExternally(address)
    }

    function openCamera(
            cameraName,
            coordinates,
            description,
            maintainer,
            imageUrl) {
        var information =
                description
                + "\n\n"
                + qsTr("Sijainti")
                + ": "
                + coordinates
                + "\n"
                + qsTr("Ylläpitäjä")
                + ": "
                + maintainer
                + "\n\n"
                + qsTr(
                    "Kuva ei välttämättä päivity "
                    + "valoisaan aikaan tai kesäkaudella."
                  )

        pageStack.push(
                    Qt.resolvedUrl(
                        "ObservationPage.qml"
                    ),
                    {
                        "pageTitle": cameraName,
                        "pageDescription":
                            qsTr("Uusin kamerakuva"),
                        "imageUrl": imageUrl,
                        "sourcePageUrl":
                            cameraPage.cameraServiceUrl,
                        "informationText":
                            information,
                        "sourceName":
                            "FMI RWC Finland / MIRACLE"
                    }
                )
    }

    function refreshAll() {
        cameraPage.refreshToken =
                new Date().getTime()

        cameraPage.lastUpdateTime =
                new Date()

        if (!noaaService.loading) {
            noaaService.refresh()
        }

        if (!fmiService.loading) {
            fmiService.refresh()
        }

        console.log(
                    "Kamerakuvat päivitetään:",
                    cameraPage.refreshToken
                )
    }

    /*
     * Tausta
     */

    Rectangle {
        anchors.fill: parent
        color: cameraPage.nightBlueColor

        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
            }

            height: Theme.paddingSmall
            color: cameraPage.auroraBlueColor
        }
    }

    /*
     * Sivun sisältö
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
                text: qsTr(
                          "Päivitä kamerakuvat ja tilannetiedot"
                      )

                enabled:
                    !noaaService.loading
                    && !fmiService.loading

                onClicked: {
                    cameraPage.refreshAll()
                }
            }

            MenuItem {
                text: qsTr(
                          "Avaa alkuperäinen kamerapalvelu"
                      )

                onClicked: {
                    cameraPage.openUrl(
                                cameraPage.cameraServiceUrl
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
                title: qsTr("Revontulikamerat")
                description: qsTr("Suomen taivas nyt")
            }

            /*
             * Havaintoarvio
             */

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    situationColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: cameraPage.cardBlueColor

                border.width: 1
                border.color:
                    cameraPage.observationColor()

                Column {
                    id: situationColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "KAMERATILANTEEN ARVIO"
                              )

                        color:
                            cameraPage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeExtraSmall

                        font.bold: true

                        horizontalAlignment:
                            Text.AlignHCenter
                    }

                    Label {
                        width: parent.width

                        text:
                            cameraPage.observationTitle()

                        color:
                            cameraPage.observationColor()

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
                            cameraPage
                            .observationDescription()

                        color:
                            cameraPage.primaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: cameraPage.borderColor
                    }

                    Row {
                        width: parent.width
                        spacing: Theme.paddingMedium

                        Column {
                            width:
                                (parent.width
                                 - parent.spacing) / 2

                            spacing: Theme.paddingSmall

                            Label {
                                width: parent.width

                                text: "NOAA Kp"

                                color:
                                    cameraPage
                                    .secondaryTextColor

                                font.pixelSize:
                                    Theme.fontSizeExtraSmall

                                horizontalAlignment:
                                    Text.AlignHCenter
                            }

                            Label {
                                width: parent.width

                                text:
                                    cameraPage.formattedKp()

                                color:
                                    cameraPage.activityColor()

                                font.pixelSize:
                                    Theme.fontSizeLarge

                                font.bold: true

                                horizontalAlignment:
                                    Text.AlignHCenter
                            }
                        }

                        Column {
                            width:
                                (parent.width
                                 - parent.spacing) / 2

                            spacing: Theme.paddingSmall

                            Label {
                                width: parent.width

                                text: qsTr("Pilvisyys")

                                color:
                                    cameraPage
                                    .secondaryTextColor

                                font.pixelSize:
                                    Theme.fontSizeExtraSmall

                                horizontalAlignment:
                                    Text.AlignHCenter
                            }

                            Label {
                                width: parent.width

                                text:
                                    cameraPage
                                    .formattedCloudCover()

                                color:
                                    cameraPage.auroraPurpleColor

                                font.pixelSize:
                                    Theme.fontSizeLarge

                                font.bold: true

                                horizontalAlignment:
                                    Text.AlignHCenter
                            }
                        }
                    }

                    Label {
                        width: parent.width

                        text:
                            qsTr("Päivitetty")
                            + ": "
                            + cameraPage
                              .formattedUpdateTime()

                        color:
                            cameraPage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeExtraSmall

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }
                }
            }

            /*
             * Kamerat
             */

            SectionHeader {
                text: qsTr("Kamerat")
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Napauta kamerakorttia tai kuvaa "
                          + "avataksesi kuvan suurempana."
                      )

                color:
                    cameraPage.secondaryTextColor

                font.pixelSize:
                    Theme.fontSizeExtraSmall

                horizontalAlignment:
                    Text.AlignHCenter

                wrapMode: Text.Wrap
            }

            Repeater {
                model: cameraModel

                Rectangle {
                    id: cameraCard

                    x: Theme.horizontalPageMargin

                    width:
                        contentColumn.width
                        - 2 * Theme.horizontalPageMargin

                    height:
                        cameraCardColumn.height
                        + 2 * Theme.paddingLarge

                    radius: Theme.paddingLarge
                    color: cameraPage.cardBlueColor

                    border.width: 1
                    border.color:
                        cameraImage.status === Image.Ready
                        ? cameraPage.auroraGreenColor
                        : cameraPage.borderColor

                    Column {
                        id: cameraCardColumn

                        x: Theme.paddingLarge
                        y: Theme.paddingLarge

                        width:
                            parent.width
                            - 2 * Theme.paddingLarge

                        spacing: Theme.paddingMedium

                        Row {
                            width: parent.width
                            spacing: Theme.paddingMedium

                            Column {
                                width:
                                    parent.width
                                    - cameraCodeLabel.width
                                    - parent.spacing

                                spacing: Theme.paddingSmall

                                Label {
                                    width: parent.width

                                    text: cameraName
                                    color:
                                        cameraPage.auroraGreenColor

                                    font.pixelSize:
                                        Theme.fontSizeLarge

                                    font.bold: true
                                    wrapMode: Text.Wrap
                                }

                                Label {
                                    width: parent.width

                                    text: cameraCoordinates

                                    color:
                                        cameraPage
                                        .secondaryTextColor

                                    font.pixelSize:
                                        Theme.fontSizeExtraSmall

                                    wrapMode: Text.Wrap
                                }
                            }

                            Rectangle {
                                id: cameraCodeLabel

                                width: Theme.itemSizeSmall
                                height: Theme.itemSizeSmall * 0.66

                                radius: Theme.paddingSmall
                                color:
                                    cameraPage.cardHighlightColor

                                border.width: 1
                                border.color:
                                    cameraPage.borderColor

                                Label {
                                    anchors.centerIn: parent

                                    text: cameraCode

                                    color:
                                        cameraPage.auroraBlueColor

                                    font.pixelSize:
                                        Theme.fontSizeExtraSmall

                                    font.bold: true
                                }
                            }
                        }

                        Item {
                            width: parent.width
                            height: Theme.itemSizeHuge * 2.25

                            Rectangle {
                                anchors.fill: parent

                                radius: Theme.paddingMedium
                                color: "#02060C"

                                border.width: 1
                                border.color:
                                    cameraPage.borderColor

                                clip: true

                                Image {
                                    id: cameraImage

                                    anchors.fill: parent
                                    anchors.margins: 1

                                    source:
                                        cameraPage
                                        .refreshedImageUrl(
                                            cameraImageUrl
                                        )

                                    asynchronous: true
                                    cache: false
                                    smooth: true

                                    fillMode:
                                        Image.PreserveAspectFit

                                    onStatusChanged: {
                                        if (status
                                                === Image.Error) {
                                            console.warn(
                                                        "Kamerakuvaa "
                                                        + "ei voitu "
                                                        + "ladata:",
                                                        cameraName,
                                                        source
                                                    )
                                        }
                                    }
                                }

                                BusyIndicator {
                                    anchors.centerIn: parent

                                    running:
                                        cameraImage.status
                                        === Image.Loading

                                    size:
                                        BusyIndicatorSize.Medium
                                }

                                Column {
                                    anchors {
                                        left: parent.left
                                        right: parent.right
                                        verticalCenter:
                                            parent.verticalCenter
                                    }

                                    visible:
                                        cameraImage.status
                                        === Image.Error

                                    spacing: Theme.paddingSmall

                                    Label {
                                        width: parent.width

                                        text: qsTr(
                                                  "Kuvaa ei voitu "
                                                  + "ladata"
                                              )

                                        color:
                                            cameraPage.errorColor

                                        font.bold: true

                                        horizontalAlignment:
                                            Text.AlignHCenter

                                        wrapMode: Text.Wrap
                                    }

                                    Label {
                                        x: Theme.paddingMedium
                                        width:
                                            parent.width
                                            - 2 * x

                                        text: qsTr(
                                                  "Kuva ei "
                                                  + "välttämättä "
                                                  + "päivity "
                                                  + "valoisaan aikaan."
                                              )

                                        color:
                                            cameraPage
                                            .secondaryTextColor

                                        font.pixelSize:
                                            Theme.fontSizeExtraSmall

                                        horizontalAlignment:
                                            Text.AlignHCenter

                                        wrapMode: Text.Wrap
                                    }
                                }

                                MouseArea {
                                    anchors.fill: parent

                                    onClicked: {
                                        cameraPage.openCamera(
                                                    cameraName,
                                                    cameraCoordinates,
                                                    cameraDescription,
                                                    cameraMaintainer,
                                                    cameraImageUrl
                                                )
                                    }
                                }
                            }
                        }

                        Label {
                            width: parent.width

                            text: cameraDescription

                            color:
                                cameraPage.primaryTextColor

                            font.pixelSize:
                                Theme.fontSizeSmall

                            wrapMode: Text.Wrap
                        }

                        Label {
                            width: parent.width

                            text:
                                qsTr("Ylläpitäjä")
                                + ": "
                                + cameraMaintainer

                            color:
                                cameraPage.secondaryTextColor

                            font.pixelSize:
                                Theme.fontSizeExtraSmall

                            wrapMode: Text.Wrap
                        }

                        Button {
                            anchors.horizontalCenter:
                                parent.horizontalCenter

                            text: qsTr("Avaa suurempana")

                            onClicked: {
                                cameraPage.openCamera(
                                            cameraName,
                                            cameraCoordinates,
                                            cameraDescription,
                                            cameraMaintainer,
                                            cameraImageUrl
                                        )
                            }
                        }
                    }
                }
            }

            /*
             * Tietoa kameroista
             */

            SectionHeader {
                text: qsTr("Tietoa kameroista")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    informationColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: cameraPage.cardBlueColor

                border.width: 1
                border.color: cameraPage.borderColor

                Column {
                    id: informationColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Osa kamerakuvista ei päivity "
                                  + "valoisaan aikaan eikä "
                                  + "kesäkaudella."
                              )

                        color: cameraPage.warningColor
                        font.pixelSize: Theme.fontSizeSmall
                        font.bold: true

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Pilvet, sumu, sade, kuutamo "
                                  + "ja kameran linssiin kertynyt "
                                  + "lumi voivat vaikuttaa kuvaan."
                              )

                        color:
                            cameraPage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Kamerassa näkyvät revontulet "
                                  + "eivät välttämättä näy samalla "
                                  + "tavalla paljaalla silmällä."
                              )

                        color:
                            cameraPage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }
                }
            }

            /*
             * Päivitys ja lähteet
             */

            BusyIndicator {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                running:
                    noaaService.loading
                    || fmiService.loading

                size: BusyIndicatorSize.Medium
            }

            Button {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                text:
                    noaaService.loading
                    || fmiService.loading
                    ? qsTr("Päivitetään...")
                    : qsTr(
                        "Päivitä kuvat ja tilannetiedot"
                      )

                enabled:
                    !noaaService.loading
                    && !fmiService.loading

                onClicked: {
                    cameraPage.refreshAll()
                }
            }

            Button {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                text: qsTr(
                          "Avaa alkuperäinen kamerapalvelu"
                      )

                onClicked: {
                    cameraPage.openUrl(
                                cameraPage.cameraServiceUrl
                            )
                }
            }

            Button {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                text: qsTr(
                          "Avaa FMI:n avaruussääpalvelu"
                      )

                onClicked: {
                    cameraPage.openUrl(
                                cameraPage.fmiSpaceWeatherUrl
                            )
                }
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Kamerakuvat: FMI RWC Finland, "
                          + "MIRACLE, Jyväskylän Sirius ry, "
                          + "Metsähovin radiotutkimusasema "
                          + "ja Aalto-yliopisto."
                      )

                color:
                    cameraPage.secondaryTextColor

                font.pixelSize:
                    Theme.fontSizeExtraSmall

                horizontalAlignment:
                    Text.AlignHCenter

                wrapMode: Text.Wrap
            }

            Item {
                width: 1
                height: Theme.paddingLarge
            }
        }
    }

    Component.onCompleted: {
        cameraPage.refreshAll()
    }
}

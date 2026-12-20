import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: auroraPage

    allowedOrientations: Orientation.All

    readonly property color nightBlueColor: "#07111F"
    readonly property color cardBlueColor: "#0E1B2D"
    readonly property color borderColor: "#29445F"
    readonly property color auroraGreenColor: "#55E0A3"
    readonly property color auroraBlueColor: "#57C1E8"
    readonly property color warningColor: "#FFD166"
    readonly property color errorColor: "#FF6B7A"
    readonly property color primaryTextColor: "#FFFFFF"
    readonly property color secondaryTextColor: "#B7C5D8"

    readonly property string noaaUrl:
        "https://www.swpc.noaa.gov/"

    function openUrl(url) {
        var address = String(url || "").trim()

        if (address.length === 0) {
            return
        }

        Qt.openUrlExternally(address)
    }

    function kpValue() {
        if (!noaaService.hasData) {
            return NaN
        }

        return Number(noaaService.kpIndex)
    }

    function formattedKp() {
        var kp = kpValue()

        if (isNaN(kp)) {
            return "–"
        }

        return kp.toFixed(1)
    }

    function gScale() {
        var kp = kpValue()

        if (isNaN(kp)) {
            return "–"
        }

        if (kp >= 9.0) {
            return "G5"
        }

        if (kp >= 8.0) {
            return "G4"
        }

        if (kp >= 7.0) {
            return "G3"
        }

        if (kp >= 6.0) {
            return "G2"
        }

        if (kp >= 5.0) {
            return "G1"
        }

        return "G0"
    }

    function activityTitle() {
        var kp = kpValue()

        if (isNaN(kp)) {
            return qsTr("Odotetaan Kp-tietoja")
        }

        if (kp >= 9.0) {
            return qsTr(
                        "Äärimmäinen geomagneettinen myrsky"
                    )
        }

        if (kp >= 8.0) {
            return qsTr(
                        "Erittäin voimakas geomagneettinen myrsky"
                    )
        }

        if (kp >= 7.0) {
            return qsTr(
                        "Voimakas geomagneettinen myrsky"
                    )
        }

        if (kp >= 6.0) {
            return qsTr(
                        "Kohtalainen geomagneettinen myrsky"
                    )
        }

        if (kp >= 5.0) {
            return qsTr(
                        "Vähäinen geomagneettinen myrsky"
                    )
        }

        if (kp >= 4.0) {
            return qsTr("Aktiivinen")
        }

        if (kp >= 3.0) {
            return qsTr("Kohonnut")
        }

        return qsTr("Rauhallinen")
    }

    function activityDescription() {
        var kp = kpValue()

        if (isNaN(kp)) {
            return qsTr(
                        "Geomagneettisen aktiivisuuden "
                        + "tietoja ei ole vielä saatavilla."
                    )
        }

        if (kp >= 7.0) {
            return qsTr(
                        "Geomagneettinen aktiivisuus on erittäin "
                        + "voimakasta. Revontulet voivat näkyä "
                        + "tavallista etelämpänä."
                    )
        }

        if (kp >= 5.0) {
            return qsTr(
                        "Geomagneettinen myrsky on käynnissä. "
                        + "Revontulia voi näkyä laajalla "
                        + "alueella Suomessa."
                    )
        }

        if (kp >= 4.0) {
            return qsTr(
                        "Geomagneettinen aktiivisuus on kohonnut. "
                        + "Revontulet ovat mahdollisia Suomessa."
                    )
        }

        if (kp >= 3.0) {
            return qsTr(
                        "Revontulet ovat mahdollisia erityisesti "
                        + "Pohjois-Suomessa."
                    )
        }

        return qsTr(
                    "Geomagneettinen aktiivisuus on vähäistä."
                )
    }

    function activityColor() {
        var kp = kpValue()

        if (isNaN(kp)) {
            return secondaryTextColor
        }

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

    function cloudCoverValue() {
        if (!fmiService.hasData) {
            return NaN
        }

        return Number(fmiService.cloudCover)
    }

    function formattedCloudCover() {
        var cloudCover = cloudCoverValue()

        if (isNaN(cloudCover)) {
            return "–"
        }

        return Math.round(cloudCover) + " %"
    }

    function visibilityTitle() {
        if (!noaaService.hasData
                && !fmiService.hasData) {
            return qsTr("Odotetaan tietoja")
        }

        if (!fmiService.hasData) {
            return qsTr("Paikallinen säätieto puuttuu")
        }

        var cloudCover = cloudCoverValue()

        if (isNaN(cloudCover)) {
            return qsTr("Pilvisyystieto puuttuu")
        }

        if (cloudCover >= 90.0) {
            return qsTr(
                        "Havaitseminen estynyt pilvisyyden vuoksi"
                    )
        }

        if (!noaaService.hasData) {
            return qsTr("Kp-tieto puuttuu")
        }

        var kp = kpValue()

        if (kp >= 5.0 && cloudCover <= 40.0) {
            return qsTr("Erittäin hyvä")
        }

        if (kp >= 4.0 && cloudCover <= 60.0) {
            return qsTr("Hyvä")
        }

        if (kp >= 3.0 && cloudCover <= 75.0) {
            return qsTr("Kohtalainen")
        }

        return qsTr("Huono")
    }

    function visibilityDescription() {
        if (!fmiService.hasData) {
            return qsTr(
                        "Paikallista pilvisyystietoa "
                        + "ei ole vielä saatavilla."
                    )
        }

        var cloudCover = cloudCoverValue()

        if (isNaN(cloudCover)) {
            return qsTr(
                        "Pilvisyyttä ei voida arvioida."
                    )
        }

        if (cloudCover >= 90.0) {
            return qsTr(
                        "Pilvipeite estää todennäköisesti "
                        + "taivaan havainnoinnin."
                    )
        }

        if (cloudCover >= 70.0) {
            return qsTr(
                        "Runsas pilvisyys heikentää "
                        + "revontulien havaitsemista."
                    )
        }

        if (cloudCover >= 40.0) {
            return qsTr(
                        "Taivaalla on pilviä, mutta "
                        + "havaintoaukkoja voi esiintyä."
                    )
        }

        return qsTr(
                    "Taivas on pilvisyyden perusteella "
                    + "melko havaintokelpoinen."
                )
    }

    function visibilityColor() {
        var title = visibilityTitle()

        if (title === qsTr("Erittäin hyvä")
                || title === qsTr("Hyvä")) {
            return auroraGreenColor
        }

        if (title === qsTr("Kohtalainen")) {
            return warningColor
        }

        if (title === qsTr(
                    "Havaitseminen estynyt pilvisyyden vuoksi"
                )) {
            return errorColor
        }

        return secondaryTextColor
    }

    Rectangle {
        anchors.fill: parent
        color: auroraPage.nightBlueColor
    }

    SilicaFlickable {
        id: flickable

        anchors.fill: parent
        contentHeight: contentColumn.height + Theme.paddingLarge
        clip: true

        PullDownMenu {
            MenuItem {
                text: qsTr("Päivitä kaikki tiedot")

                enabled:
                    !noaaService.loading
                    && !fmiService.loading

                onClicked: {
                    noaaService.refresh()
                    fmiService.refresh()
                }
            }

            MenuItem {
                text: qsTr("Aurora Finland")

                onClicked: {
                    pageStack.push(
                                Qt.resolvedUrl(
                                    "AuroraFinlandPage.qml"
                                )
                            )
                }
            }

            MenuItem {
                text: qsTr("Avaa NOAA:n avaruussääpalvelu")

                onClicked: {
                    auroraPage.openUrl(
                                auroraPage.noaaUrl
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
                title: qsTr("Revontulet ja avaruussää")
                description: AppSettings.placeName
            }

            SectionHeader {
                text: qsTr("Geomagneettinen aktiivisuus")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    activityColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: auroraPage.cardBlueColor

                border.width: 1
                border.color: auroraPage.activityColor()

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

                        text:
                            noaaService.hasData
                            ? "Kp "
                              + auroraPage.formattedKp()
                              + " · "
                              + auroraPage.gScale()
                            : qsTr("Odotetaan Kp-tietoja")

                        color: auroraPage.activityColor()

                        font.pixelSize: Theme.fontSizeHuge
                        font.bold: true

                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: auroraPage.activityTitle()

                        color: auroraPage.primaryTextColor
                        font.pixelSize: Theme.fontSizeLarge
                        font.bold: true

                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: auroraPage.activityDescription()

                        color: auroraPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                    }
                }
            }

            SectionHeader {
                text: qsTr("Paikallinen näkyvyys")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    visibilityColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: auroraPage.cardBlueColor

                border.width: 1
                border.color: auroraPage.visibilityColor()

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

                        text: AppSettings.placeName

                        color: auroraPage.auroraBlueColor
                        font.pixelSize: Theme.fontSizeLarge
                        font.bold: true

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: auroraPage.visibilityTitle()

                        color: auroraPage.visibilityColor()
                        font.pixelSize: Theme.fontSizeExtraLarge
                        font.bold: true

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: auroraPage.visibilityDescription()

                        color: auroraPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: auroraPage.borderColor
                    }

                    Label {
                        width: parent.width

                        text:
                            qsTr("Pilvisyys")
                            + ": "
                            + auroraPage.formattedCloudCover()

                        color: auroraPage.primaryTextColor
                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text:
                            fmiService.hasData
                            ? qsTr("Lämpötila: %1 °C")
                              .arg(
                                  Number(
                                      fmiService.temperature
                                  ).toFixed(1)
                              )
                            : qsTr(
                                  "Lämpötilatietoa "
                                  + "ei ole saatavilla"
                              )

                        color: auroraPage.primaryTextColor
                        wrapMode: Text.Wrap
                    }
                }
            }

            SectionHeader {
                text: qsTr("Kp-asteikko")
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text:
                    qsTr("G0 · Kp 0–4 · Ei geomagneettista myrskyä")
                    + "\n"
                    + qsTr("G1 · Kp 5 · Vähäinen myrsky")
                    + "\n"
                    + qsTr("G2 · Kp 6 · Kohtalainen myrsky")
                    + "\n"
                    + qsTr("G3 · Kp 7 · Voimakas myrsky")
                    + "\n"
                    + qsTr(
                        "G4 · Kp 8 · Erittäin voimakas myrsky"
                      )
                    + "\n"
                    + qsTr("G5 · Kp 9 · Äärimmäinen myrsky")

                color: auroraPage.secondaryTextColor
                font.pixelSize: Theme.fontSizeSmall
                wrapMode: Text.Wrap
            }

            SectionHeader {
                text: qsTr("Tietoa näkyvyysarviosta")
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Sail Aurora yhdistää NOAA:n "
                          + "planetaarisen Kp-indeksin ja "
                          + "Ilmatieteen laitoksen paikallisen "
                          + "pilvisyystiedon suuntaa-antavaksi "
                          + "havaittavuusarvioksi."
                      )

                color: auroraPage.secondaryTextColor
                font.pixelSize: Theme.fontSizeSmall
                wrapMode: Text.Wrap
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Arvio ei huomioi päivänvaloa, "
                          + "valosaastetta, sadetta tai "
                          + "havaintopaikan esteitä eikä takaa "
                          + "revontulien näkymistä."
                      )

                color: auroraPage.secondaryTextColor
                font.pixelSize: Theme.fontSizeSmall
                wrapMode: Text.Wrap
            }

            BusyIndicator {
                anchors.horizontalCenter: parent.horizontalCenter

                running:
                    noaaService.loading
                    || fmiService.loading

                size: BusyIndicatorSize.Medium
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter

                text:
                    noaaService.loading || fmiService.loading
                    ? qsTr("Päivitetään...")
                    : qsTr("Päivitä kaikki tiedot")

                enabled:
                    !noaaService.loading
                    && !fmiService.loading

                onClicked: {
                    noaaService.refresh()
                    fmiService.refresh()
                }
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter

                text: qsTr("Avaa NOAA:n avaruussääpalvelu")

                onClicked: {
                    auroraPage.openUrl(
                                auroraPage.noaaUrl
                            )
                }
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Tietolähteet: NOAA Space Weather "
                          + "Prediction Center ja "
                          + "Ilmatieteen laitos."
                      )

                color: auroraPage.secondaryTextColor
                font.pixelSize: Theme.fontSizeExtraSmall

                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.Wrap
            }

            Item {
                width: 1
                height: Theme.paddingLarge
            }
        }
    }

    Component.onCompleted: {
        if (!noaaService.hasData
                && !noaaService.loading) {
            noaaService.refresh()
        }

        if (!fmiService.hasData
                && !fmiService.loading) {
            fmiService.refresh()
        }
    }
}

import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: spaceWeatherFinlandPage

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

    readonly property string spaceWeatherUrl:
        "https://www.ilmatieteenlaitos.fi/avaruussaa"

    readonly property string rIndexUrl:
        "https://space.fmi.fi/MIRACLE/RWC/r-index/en/"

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

    function geomagneticTitle() {
        var kp = kpValue()

        if (isNaN(kp)) {
            return qsTr("Odotetaan aktiivisuustietoja")
        }

        if (kp >= 7.0) {
            return qsTr("Erittäin voimakas aktiivisuus")
        }

        if (kp >= 5.0) {
            return qsTr("Voimakas aktiivisuus")
        }

        if (kp >= 4.0) {
            return qsTr("Kohonnut aktiivisuus")
        }

        if (kp >= 3.0) {
            return qsTr("Revontulet mahdollisia")
        }

        return qsTr("Rauhallinen tilanne")
    }

    function geomagneticDescription() {
        var kp = kpValue()

        if (isNaN(kp)) {
            return qsTr(
                        "Geomagneettisen aktiivisuuden tietoja "
                        + "ei ole vielä saatavilla."
                    )
        }

        if (kp >= 7.0) {
            return qsTr(
                        "Geomagneettinen aktiivisuus on erittäin "
                        + "voimakasta. Revontulet voivat näkyä "
                        + "laajalla alueella Suomessa."
                    )
        }

        if (kp >= 5.0) {
            return qsTr(
                        "Geomagneettinen myrsky on käynnissä. "
                        + "Revontulia voi näkyä myös "
                        + "Etelä-Suomessa."
                    )
        }

        if (kp >= 4.0) {
            return qsTr(
                        "Revontulet ovat mahdollisia laajalla "
                        + "alueella Suomessa."
                    )
        }

        if (kp >= 3.0) {
            return qsTr(
                        "Revontulet ovat mahdollisia etenkin "
                        + "Pohjois-Suomessa."
                    )
        }

        return qsTr(
                    "Geomagneettinen aktiivisuus on vähäistä. "
                    + "Revontulien todennäköisyys on pieni."
                )
    }

    function geomagneticColor() {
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

    function weatherTitle() {
        var cloudCover = cloudCoverValue()

        if (isNaN(cloudCover)) {
            return qsTr("Odotetaan paikallista säätietoa")
        }

        if (cloudCover >= 90.0) {
            return qsTr("Pilvinen")
        }

        if (cloudCover >= 70.0) {
            return qsTr("Enimmäkseen pilvinen")
        }

        if (cloudCover >= 40.0) {
            return qsTr("Puolipilvinen")
        }

        if (cloudCover >= 20.0) {
            return qsTr("Melko selkeä")
        }

        return qsTr("Selkeä")
    }

    function weatherDescription() {
        var cloudCover = cloudCoverValue()

        if (isNaN(cloudCover)) {
            return qsTr(
                        "Paikallista pilvisyystietoa ei ole "
                        + "vielä saatavilla."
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
                        "Runsas pilvisyys heikentää merkittävästi "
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
                    "Pilvisyys mahdollistaa taivaan "
                    + "havainnoinnin melko hyvin."
                )
    }

    function weatherColor() {
        var cloudCover = cloudCoverValue()

        if (isNaN(cloudCover)) {
            return secondaryTextColor
        }

        if (cloudCover >= 90.0) {
            return errorColor
        }

        if (cloudCover >= 70.0) {
            return warningColor
        }

        if (cloudCover >= 40.0) {
            return auroraBlueColor
        }

        return auroraGreenColor
    }

    function combinedAssessment() {
        var kp = kpValue()
        var cloudCover = cloudCoverValue()

        if (isNaN(kp) && isNaN(cloudCover)) {
            return qsTr("Odotetaan tietoja")
        }

        if (isNaN(kp)) {
            return qsTr(
                        "Säätieto on saatavilla, mutta "
                        + "geomagneettinen tieto puuttuu."
                    )
        }

        if (isNaN(cloudCover)) {
            return qsTr(
                        "Geomagneettinen tieto on saatavilla, "
                        + "mutta pilvisyystieto puuttuu."
                    )
        }

        if (cloudCover >= 90.0) {
            return qsTr(
                        "Pilvipeite estää tällä hetkellä "
                        + "revontulien havaitsemisen."
                    )
        }

        if (kp >= 5.0 && cloudCover <= 50.0) {
            return qsTr(
                        "Revontulien havaitsemiseen on "
                        + "erittäin hyvät mahdollisuudet."
                    )
        }

        if (kp >= 4.0 && cloudCover <= 70.0) {
            return qsTr(
                        "Revontulien havaitsemiseen on "
                        + "hyvät mahdollisuudet."
                    )
        }

        if (kp >= 3.0 && cloudCover <= 70.0) {
            return qsTr(
                        "Revontulet voivat olla mahdollisia. "
                        + "Tarkkaile pohjoistaivasta."
                    )
        }

        if (kp < 3.0) {
            return qsTr(
                        "Geomagneettinen aktiivisuus on tällä "
                        + "hetkellä vähäistä."
                    )
        }

        return qsTr(
                    "Geomagneettinen aktiivisuus on kohonnut, "
                    + "mutta pilvisyys heikentää havaittavuutta."
                )
    }

    function combinedAssessmentColor() {
        var kp = kpValue()
        var cloudCover = cloudCoverValue()

        if (isNaN(kp) || isNaN(cloudCover)) {
            return secondaryTextColor
        }

        if (cloudCover >= 90.0) {
            return errorColor
        }

        if (kp >= 5.0 && cloudCover <= 50.0) {
            return auroraGreenColor
        }

        if (kp >= 4.0 && cloudCover <= 70.0) {
            return auroraGreenColor
        }

        if (kp >= 3.0 && cloudCover <= 70.0) {
            return warningColor
        }

        return secondaryTextColor
    }

    Rectangle {
        anchors.fill: parent
        color: spaceWeatherFinlandPage.nightBlueColor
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
                text: qsTr("Avaa FMI:n avaruussääpalvelu")

                onClicked: {
                    spaceWeatherFinlandPage.openUrl(
                                spaceWeatherFinlandPage.spaceWeatherUrl
                            )
                }
            }

            MenuItem {
                text: qsTr("Avaa FMI:n R-indeksipalvelu")

                onClicked: {
                    spaceWeatherFinlandPage.openUrl(
                                spaceWeatherFinlandPage.rIndexUrl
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
                title: qsTr("Avaruussää Suomessa")
                description: AppSettings.placeName
            }

            SectionHeader {
                text: qsTr("Tilannearvio")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    assessmentColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: spaceWeatherFinlandPage.cardBlueColor

                border.width: 1
                border.color:
                    spaceWeatherFinlandPage
                    .combinedAssessmentColor()

                Column {
                    id: assessmentColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text: AppSettings.placeName

                        color:
                            spaceWeatherFinlandPage
                            .auroraBlueColor

                        font.pixelSize: Theme.fontSizeLarge
                        font.bold: true

                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text:
                            spaceWeatherFinlandPage
                            .combinedAssessment()

                        color:
                            spaceWeatherFinlandPage
                            .combinedAssessmentColor()

                        font.pixelSize:
                            Theme.fontSizeExtraLarge

                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                    }
                }
            }

            SectionHeader {
                text: qsTr("Geomagneettinen aktiivisuus")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    geomagneticColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: spaceWeatherFinlandPage.cardBlueColor

                border.width: 1
                border.color:
                    spaceWeatherFinlandPage
                    .geomagneticColor()

                Column {
                    id: geomagneticColumn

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
                              + spaceWeatherFinlandPage
                                .formattedKp()
                            : qsTr("Odotetaan Kp-tietoja")

                        color:
                            spaceWeatherFinlandPage
                            .geomagneticColor()

                        font.pixelSize: Theme.fontSizeHuge
                        font.bold: true
                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text:
                            spaceWeatherFinlandPage
                            .geomagneticTitle()

                        color:
                            spaceWeatherFinlandPage
                            .primaryTextColor

                        font.pixelSize: Theme.fontSizeLarge
                        font.bold: true
                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text:
                            spaceWeatherFinlandPage
                            .geomagneticDescription()

                        color:
                            spaceWeatherFinlandPage
                            .secondaryTextColor

                        font.pixelSize: Theme.fontSizeSmall
                        wrapMode: Text.Wrap
                    }
                }
            }

            SectionHeader {
                text: qsTr("Paikallinen sää")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    weatherColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: spaceWeatherFinlandPage.cardBlueColor

                border.width: 1
                border.color:
                    spaceWeatherFinlandPage.weatherColor()

                Column {
                    id: weatherColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text:
                            spaceWeatherFinlandPage.weatherTitle()

                        color:
                            spaceWeatherFinlandPage.weatherColor()

                        font.pixelSize:
                            Theme.fontSizeExtraLarge

                        font.bold: true
                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text:
                            qsTr("Pilvisyys")
                            + ": "
                            + spaceWeatherFinlandPage
                              .formattedCloudCover()

                        color:
                            spaceWeatherFinlandPage
                            .primaryTextColor

                        font.pixelSize: Theme.fontSizeMedium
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

                        color:
                            spaceWeatherFinlandPage
                            .primaryTextColor

                        font.pixelSize: Theme.fontSizeMedium
                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text:
                            spaceWeatherFinlandPage
                            .weatherDescription()

                        color:
                            spaceWeatherFinlandPage
                            .secondaryTextColor

                        font.pixelSize: Theme.fontSizeSmall
                        wrapMode: Text.Wrap
                    }
                }
            }

            SectionHeader {
                text: qsTr("Tietoa Suomen avaruussäästä")
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Avaruussää tarkoittaa Auringon "
                          + "aktiivisuuden ja aurinkotuulen "
                          + "aiheuttamia muutoksia Maan "
                          + "lähiavaruudessa ja magneettikentässä."
                      )

                color:
                    spaceWeatherFinlandPage
                    .secondaryTextColor

                font.pixelSize: Theme.fontSizeSmall
                wrapMode: Text.Wrap
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Geomagneettinen aktiivisuus voi "
                          + "aiheuttaa revontulia ja vaikuttaa "
                          + "esimerkiksi satelliitteihin, "
                          + "radioliikenteeseen ja sähköverkkoihin."
                      )

                color:
                    spaceWeatherFinlandPage
                    .secondaryTextColor

                font.pixelSize: Theme.fontSizeSmall
                wrapMode: Text.Wrap
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Tämän sivun arvio perustuu NOAA:n "
                          + "planetaariseen Kp-indeksiin ja "
                          + "Ilmatieteen laitoksen paikalliseen "
                          + "pilvisyystietoon."
                      )

                color:
                    spaceWeatherFinlandPage
                    .secondaryTextColor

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

                text: qsTr("Avaa FMI:n avaruussääpalvelu")

                onClicked: {
                    spaceWeatherFinlandPage.openUrl(
                                spaceWeatherFinlandPage
                                .spaceWeatherUrl
                            )
                }
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter

                text: qsTr("Avaa FMI:n R-indeksipalvelu")

                onClicked: {
                    spaceWeatherFinlandPage.openUrl(
                                spaceWeatherFinlandPage
                                .rIndexUrl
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

                color:
                    spaceWeatherFinlandPage
                    .secondaryTextColor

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

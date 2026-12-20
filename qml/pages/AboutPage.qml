import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: aboutPage

    allowedOrientations: Orientation.All

    readonly property string applicationName: "Sail Aurora"
    readonly property string applicationVersion: "0.2.0"
    readonly property string applicationIdentifier:
        "harbour-sailaurora"

    readonly property string developerName:
        "Mikko Tenhunen"

    readonly property string aiAssistantName:
        "Microsoft 365 Copilot"

    readonly property string aiModelName:
        "GPT-5.6 Sol Think"

    readonly property string projectUrl:
        "https://www.mikko-tenhunen.com/"
        + "sovellukset/jolla-sovellukset"

    readonly property string aiScoreUrl:
        "https://github.com/sailfishos-chum/"
        + "main/pull/126"

    readonly property string noaaUrl:
        "https://www.swpc.noaa.gov/"

    readonly property string fmiUrl:
        "https://www.ilmatieteenlaitos.fi/avoin-data"

    readonly property string rwcUrl:
        "https://rwc-finland.fmi.fi/"

    readonly property string miracleUrl:
        "https://space.fmi.fi/MIRACLE/"

    readonly property string nasaUrl:
        "https://sdo.gsfc.nasa.gov/"

    readonly property string mitUrl:
        "https://opensource.org/license/mit"

    readonly property string creativeCommonsUrl:
        "https://creativecommons.org/licenses/by/4.0/"

    readonly property string nasaUsageUrl:
        "https://www.nasa.gov/nasa-brand-center/"
        + "images-and-media/"

    readonly property color nightBlueColor: "#07111F"
    readonly property color cardBlueColor: "#0E1B2D"
    readonly property color cardHighlightColor: "#14283D"
    readonly property color borderColor: "#29445F"

    readonly property color auroraGreenColor: "#55E0A3"
    readonly property color auroraBlueColor: "#57C1E8"
    readonly property color auroraPurpleColor: "#8A5CFF"
    readonly property color warningColor: "#FFD166"

    readonly property color primaryTextColor: "#FFFFFF"
    readonly property color secondaryTextColor: "#B7C5D8"

    readonly property color finlandBlueColor: "#003580"
    readonly property color europeBlueColor: "#003399"
    readonly property color europeYellowColor: "#FFCC00"
    readonly property color unitedKingdomBlueColor: "#012169"
    readonly property color unitedKingdomRedColor: "#C8102E"

    function openUrl(url) {
        var address = String(url || "").trim()

        if (address.length === 0) {
            return
        }

        Qt.openUrlExternally(address)
    }

    Rectangle {
        anchors.fill: parent
        color: aboutPage.nightBlueColor

        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
            }

            height: Theme.paddingSmall
            color: aboutPage.auroraBlueColor
        }
    }

    SilicaFlickable {
        id: flickable

        anchors.fill: parent

        contentHeight:
            contentColumn.height
            + Theme.paddingLarge

        clip: true

        PullDownMenu {
            MenuItem {
                text: qsTr("Avaa projektin verkkosivu")

                onClicked: {
                    aboutPage.openUrl(
                                aboutPage.projectUrl
                            )
                }
            }

            MenuItem {
                text: qsTr(
                          "Avaa AI Score -luokituksen kuvaus"
                      )

                onClicked: {
                    aboutPage.openUrl(
                                aboutPage.aiScoreUrl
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
                title: qsTr("Tietoa Sail Aurorasta")
                description: qsTr(
                                 "Avaruussää ja revontulet"
                             )
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Sailfish OS -sovellus "
                          + "revontulien, avaruussään "
                          + "ja paikallisten "
                          + "havainto-olosuhteiden "
                          + "seuraamiseen."
                      )

                color: aboutPage.primaryTextColor

                font.pixelSize: Theme.fontSizeMedium

                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.Wrap
            }

            /*
             * Sovellus
             */

            SectionHeader {
                text: qsTr("Sovellus")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    applicationColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: aboutPage.cardBlueColor

                border.width: 1
                border.color: aboutPage.auroraGreenColor

                Column {
                    id: applicationColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Mitä Sail Aurora näyttää?"
                              )

                        color: aboutPage.auroraGreenColor

                        font.pixelSize: Theme.fontSizeLarge
                        font.bold: true

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "• Suomen alueellinen R-indeksi"
                                  + "\n"
                                  + "• Geomagneettinen aktiivisuustaso"
                                  + "\n"
                                  + "• NOAA:n Kp-indeksi"
                                  + "\n"
                                  + "• Paikallinen lämpötila ja pilvisyys"
                                  + "\n"
                                  + "• Revontulien näkyvyysarvio"
                                  + "\n"
                                  + "• Revontulikamerat"
                                  + "\n"
                                  + "• Ionosfääri-, Aurinko- "
                                  + "ja induktiovirtatuotteet"
                              )

                        color: aboutPage.primaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: aboutPage.borderColor
                    }

                    Label {
                        width: parent.width

                        text:
                            qsTr("Sovellustunnus")
                            + ": "
                            + aboutPage.applicationIdentifier

                        color: aboutPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeExtraSmall

                        wrapMode: Text.Wrap
                    }
                }
            }

            /*
             * Kielet
             */

            SectionHeader {
                text: qsTr("Kielet")
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Seuraavat käyttöliittymäkielet "
                          + "ovat tällä hetkellä valmiit:"
                      )

                color: aboutPage.secondaryTextColor
                font.pixelSize: Theme.fontSizeSmall

                wrapMode: Text.Wrap
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    readyLanguagesColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: aboutPage.cardBlueColor

                border.width: 1
                border.color: aboutPage.borderColor

                Column {
                    id: readyLanguagesColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingLarge

                    /*
                     * Suomen kieli ja Suomen lippu
                     */

                    Row {
                        width: parent.width
                        spacing: Theme.paddingMedium

                        Rectangle {
                            width: Theme.itemSizeLarge
                            height: width * 0.62

                            color: "#FFFFFF"
                            clip: true

                            border.width: 1
                            border.color: aboutPage.borderColor

                            Rectangle {
                                x: parent.width * 0.30

                                width: parent.width * 0.14
                                height: parent.height

                                color:
                                    aboutPage.finlandBlueColor
                            }

                            Rectangle {
                                y: parent.height * 0.39

                                width: parent.width
                                height: parent.height * 0.22

                                color:
                                    aboutPage.finlandBlueColor
                            }
                        }

                        Column {
                            anchors.verticalCenter:
                                parent.verticalCenter

                            width:
                                parent.width
                                - Theme.itemSizeLarge
                                - parent.spacing

                            spacing: Theme.paddingSmall

                            Label {
                                width: parent.width

                                text: qsTr("Suomi")

                                color:
                                    aboutPage.primaryTextColor

                                font.pixelSize:
                                    Theme.fontSizeMedium

                                font.bold: true
                            }

                            Label {
                                width: parent.width

                                text: qsTr(
                                          "Ensisijainen kieli"
                                      )

                                color:
                                    aboutPage.auroraGreenColor

                                font.pixelSize:
                                    Theme.fontSizeExtraSmall
                            }
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: aboutPage.borderColor
                    }

                    /*
                     * Englannin kieli ja Britannian lippu
                     */

                    Row {
                        width: parent.width
                        spacing: Theme.paddingMedium

                        Rectangle {
                            width: Theme.itemSizeLarge
                            height: width * 0.62

                            color:
                                aboutPage
                                .unitedKingdomBlueColor

                            clip: true

                            border.width: 1
                            border.color: aboutPage.borderColor

                            /*
                             * Union Jackin valkoiset vinoristit.
                             */

                            Rectangle {
                                anchors.centerIn: parent

                                width: parent.width * 1.25
                                height: parent.height * 0.16

                                color: "#FFFFFF"
                                rotation: 28
                            }

                            Rectangle {
                                anchors.centerIn: parent

                                width: parent.width * 1.25
                                height: parent.height * 0.16

                                color: "#FFFFFF"
                                rotation: -28
                            }

                            /*
                             * Punaiset vinoristit.
                             */

                            Rectangle {
                                anchors.centerIn: parent

                                width: parent.width * 1.25
                                height: parent.height * 0.07

                                color:
                                    aboutPage
                                    .unitedKingdomRedColor

                                rotation: 28
                            }

                            Rectangle {
                                anchors.centerIn: parent

                                width: parent.width * 1.25
                                height: parent.height * 0.07

                                color:
                                    aboutPage
                                    .unitedKingdomRedColor

                                rotation: -28
                            }

                            /*
                             * Valkoinen pääristi.
                             */

                            Rectangle {
                                anchors.centerIn: parent

                                width: parent.width
                                height: parent.height * 0.28

                                color: "#FFFFFF"
                            }

                            Rectangle {
                                anchors.centerIn: parent

                                width: parent.width * 0.18
                                height: parent.height

                                color: "#FFFFFF"
                            }

                            /*
                             * Punainen pääristi.
                             */

                            Rectangle {
                                anchors.centerIn: parent

                                width: parent.width
                                height: parent.height * 0.15

                                color:
                                    aboutPage
                                    .unitedKingdomRedColor
                            }

                            Rectangle {
                                anchors.centerIn: parent

                                width: parent.width * 0.10
                                height: parent.height

                                color:
                                    aboutPage
                                    .unitedKingdomRedColor
                            }
                        }

                        Column {
                            anchors.verticalCenter:
                                parent.verticalCenter

                            width:
                                parent.width
                                - Theme.itemSizeLarge
                                - parent.spacing

                            spacing: Theme.paddingSmall

                            Label {
                                width: parent.width

                                text: qsTr("Englanti")

                                color:
                                    aboutPage.primaryTextColor

                                font.pixelSize:
                                    Theme.fontSizeMedium

                                font.bold: true
                            }

                            Label {
                                width: parent.width

                                text: qsTr(
                                          "English translation"
                                      )

                                color:
                                    aboutPage.auroraBlueColor

                                font.pixelSize:
                                    Theme.fontSizeExtraSmall
                            }
                        }
                    }
                }
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Ruotsin, saksan, viron, norjan, "
                          + "tanskan ja ranskan "
                          + "käännöstiedostot ovat mukana "
                          + "projektissa, mutta käännökset "
                          + "eivät ole vielä täydellisiä."
                      )

                color: aboutPage.warningColor
                font.pixelSize: Theme.fontSizeSmall

                wrapMode: Text.Wrap
            }

            /*
             * Tietolähteet
             */

            SectionHeader {
                text: qsTr("Tietolähteet")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    sourceColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: aboutPage.cardBlueColor

                border.width: 1
                border.color: aboutPage.borderColor

                Column {
                    id: sourceColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text:
                            "FMI RWC Finland / "
                            + qsTr("Avaruussääkeskus")

                        color: aboutPage.auroraGreenColor
                        font.bold: true

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "R-indeksi, geomagneettinen "
                                  + "aktiivisuustaso ja "
                                  + "avaruussääkuvat."
                              )

                        color: aboutPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Button {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        text: qsTr("Avaa Avaruussääkeskus")

                        onClicked: {
                            aboutPage.openUrl(
                                        aboutPage.rwcUrl
                                    )
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: aboutPage.borderColor
                    }

                    Label {
                        width: parent.width

                        text: qsTr("Ilmatieteen laitos")

                        color: aboutPage.auroraGreenColor
                        font.bold: true
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "HARMONIE-piste-ennusteen "
                                  + "lämpötila, pilvisyys, "
                                  + "tuuli, sade ja sääsymboli."
                              )

                        color: aboutPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Button {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        text: qsTr(
                                  "Avaa Ilmatieteen laitos"
                              )

                        onClicked: {
                            aboutPage.openUrl(
                                        aboutPage.fmiUrl
                                    )
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: aboutPage.borderColor
                    }

                    Label {
                        width: parent.width

                        text:
                            "NOAA Space Weather "
                            + "Prediction Center"

                        color: aboutPage.auroraGreenColor
                        font.bold: true

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Planetaarinen Kp-indeksi "
                                  + "ja geomagneettinen aktiivisuus."
                              )

                        color: aboutPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Button {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        text: qsTr("Avaa NOAA")

                        onClicked: {
                            aboutPage.openUrl(
                                        aboutPage.noaaUrl
                                    )
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: aboutPage.borderColor
                    }

                    Label {
                        width: parent.width

                        text: "MIRACLE"

                        color: aboutPage.auroraGreenColor
                        font.bold: true
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Revontulikamerat ja "
                                  + "geomagneettiset havaintotuotteet."
                              )

                        color: aboutPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Button {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        text: qsTr("Avaa MIRACLE")

                        onClicked: {
                            aboutPage.openUrl(
                                        aboutPage.miracleUrl
                                    )
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: aboutPage.borderColor
                    }

                    Label {
                        width: parent.width

                        text:
                            "NASA Solar Dynamics Observatory"

                        color: aboutPage.auroraGreenColor
                        font.bold: true

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Auringon havaintokuvat "
                                  + "ja aktiivisuusalueet."
                              )

                        color: aboutPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Button {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        text: qsTr("Avaa NASA SDO")

                        onClicked: {
                            aboutPage.openUrl(
                                        aboutPage.nasaUrl
                                    )
                        }
                    }
                }
            }

            /*
             * Lisenssit
             */

            SectionHeader {
                text: qsTr("Lisenssit ja vastuuvapaus")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    licenceColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: aboutPage.cardBlueColor

                border.width: 1
                border.color: aboutPage.borderColor

                Column {
                    id: licenceColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text: qsTr("Sovelluksen lähdekoodi")

                        color: aboutPage.auroraBlueColor
                        font.bold: true
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Sail Aurora -sovelluksen "
                                  + "oma lähdekoodi on julkaistu "
                                  + "MIT-lisenssillä."
                              )

                        color: aboutPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Button {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        text: qsTr("Avaa MIT-lisenssi")

                        onClicked: {
                            aboutPage.openUrl(
                                        aboutPage.mitUrl
                                    )
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: aboutPage.borderColor
                    }

                    Label {
                        width: parent.width

                        text: qsTr("FMI:n avoin data")

                        color: aboutPage.auroraGreenColor
                        font.bold: true
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Ilmatieteen laitoksen "
                                  + "avoin säädata sekä "
                                  + "RWC Finlandin JSON-syötteet "
                                  + "ovat CC BY 4.0 "
                                  + "-lisensoituja. "
                                  + "Lähde: Ilmatieteen laitos."
                              )

                        color: aboutPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Button {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        text: qsTr(
                                  "Avaa CC BY 4.0 -lisenssi"
                              )

                        onClicked: {
                            aboutPage.openUrl(
                                        aboutPage
                                        .creativeCommonsUrl
                                    )
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: aboutPage.borderColor
                    }

                    Label {
                        width: parent.width

                        text: "NASA"

                        color: aboutPage.warningColor
                        font.bold: true
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "NASA-aineisto ei kuulu "
                                  + "Sail Auroran MIT-lisenssiin "
                                  + "eikä FMI:n CC BY 4.0 "
                                  + "-lisenssiin. NASA mainitaan "
                                  + "aineiston lähteenä."
                              )

                        color: aboutPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Button {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        text: qsTr(
                                  "Avaa NASA:n käyttöehdot"
                              )

                        onClicked: {
                            aboutPage.openUrl(
                                        aboutPage.nasaUsageUrl
                                    )
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: aboutPage.borderColor
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Sovelluksen tiedot, "
                                  + "värit ja näkyvyysarviot "
                                  + "ovat suuntaa-antavia. "
                                  + "Viralliset varoitukset "
                                  + "ja turvallisuustiedot "
                                  + "tulee tarkistaa "
                                  + "alkuperäiseltä viranomaiselta."
                              )

                        color: aboutPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }
                }
            }

            /*
             * Tekoäly
             */

            SectionHeader {
                text: qsTr("Tekoälyavusteinen kehitys")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    aiColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: aboutPage.cardBlueColor

                border.width: 1
                border.color: aboutPage.auroraPurpleColor

                Column {
                    id: aiColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text:
                            aboutPage.aiAssistantName
                            + "\n"
                            + aboutPage.aiModelName

                        color: aboutPage.auroraPurpleColor

                        font.pixelSize: Theme.fontSizeMedium
                        font.bold: true

                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Tekoälyä on käytetty "
                                  + "suunnittelun, ohjelmoinnin, "
                                  + "virheiden selvityksen "
                                  + "ja dokumentoinnin tukena. "
                                  + "Tekijä vastaa lopullisista "
                                  + "valinnoista ja julkaistusta "
                                  + "versiosta."
                              )

                        color: aboutPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: "AI Score: V · Vibe-coded"

                        color: aboutPage.auroraPurpleColor
                        font.bold: true

                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                    }

                    Button {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        text: qsTr(
                                  "Lisätietoja AI Score "
                                  + "-luokituksesta"
                              )

                        onClicked: {
                            aboutPage.openUrl(
                                        aboutPage.aiScoreUrl
                                    )
                        }
                    }
                }
            }

            /*
             * Tekijä ja alkuperä ovat viimeisenä.
             */

            SectionHeader {
                text: qsTr("Tekijä ja alkuperä")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    originColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: aboutPage.cardBlueColor

                border.width: 1
                border.color: aboutPage.auroraBlueColor

                Column {
                    id: originColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingLarge

                    Label {
                        width: parent.width

                        text: aboutPage.developerName

                        color: aboutPage.auroraBlueColor

                        font.pixelSize: Theme.fontSizeLarge
                        font.bold: true

                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Suunnittelu, ohjelmointi, "
                                  + "ylläpito ja julkaisu"
                              )

                        color: aboutPage.secondaryTextColor
                        font.pixelSize: Theme.fontSizeSmall

                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                    }

                    Button {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        text: qsTr(
                                  "Avaa projektin verkkosivu"
                              )

                        onClicked: {
                            aboutPage.openUrl(
                                        aboutPage.projectUrl
                                    )
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: aboutPage.borderColor
                    }

                    /*
                     * Suomen lippu ja alkuperä.
                     */

                    Row {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        spacing: Theme.paddingMedium

                        Rectangle {
                            width: Theme.itemSizeLarge
                            height: width * 0.62

                            color: "#FFFFFF"
                            clip: true

                            border.width: 1
                            border.color: aboutPage.borderColor

                            Rectangle {
                                x: parent.width * 0.30

                                width: parent.width * 0.14
                                height: parent.height

                                color:
                                    aboutPage.finlandBlueColor
                            }

                            Rectangle {
                                y: parent.height * 0.39

                                width: parent.width
                                height: parent.height * 0.22

                                color:
                                    aboutPage.finlandBlueColor
                            }
                        }

                        Column {
                            anchors.verticalCenter:
                                parent.verticalCenter

                            spacing: Theme.paddingSmall

                            Label {
                                text: qsTr("Made in Finland")

                                color:
                                    aboutPage.primaryTextColor

                                font.pixelSize:
                                    Theme.fontSizeMedium

                                font.bold: true
                            }

                            Label {
                                text: qsTr(
                                          "Valmistettu Suomessa"
                                      )

                                color:
                                    aboutPage.secondaryTextColor

                                font.pixelSize:
                                    Theme.fontSizeExtraSmall
                            }
                        }
                    }

                    /*
                     * EU-lippu kahdellatoista tähdellä.
                     */

                    Row {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        spacing: Theme.paddingMedium

                        Rectangle {
                            id: euFlag

                            width: Theme.itemSizeLarge
                            height: width * 0.62

                            color: aboutPage.europeBlueColor
                            clip: true

                            border.width: 1
                            border.color: aboutPage.borderColor

                            Item {
                                id: starCircle

                                anchors.centerIn: parent

                                width: parent.height * 0.76
                                height: width

                                Repeater {
                                    model: 12

                                    Label {
                                        readonly property real angle:
                                            (index * 30 - 90)
                                            * Math.PI / 180

                                        readonly property real orbitRadius:
                                            starCircle.width * 0.38

                                        x:
                                            starCircle.width / 2
                                            + Math.cos(angle)
                                              * orbitRadius
                                            - width / 2

                                        y:
                                            starCircle.height / 2
                                            + Math.sin(angle)
                                              * orbitRadius
                                            - height / 2

                                        text: "★"

                                        color:
                                            aboutPage
                                            .europeYellowColor

                                        font.pixelSize:
                                            Math.max(
                                                5,
                                                starCircle.width
                                                * 0.14
                                            )
                                    }
                                }
                            }
                        }

                        Column {
                            anchors.verticalCenter:
                                parent.verticalCenter

                            spacing: Theme.paddingSmall

                            Label {
                                text: qsTr("Made in Europe")

                                color:
                                    aboutPage.primaryTextColor

                                font.pixelSize:
                                    Theme.fontSizeMedium

                                font.bold: true
                            }

                            Label {
                                text: qsTr(
                                          "Valmistettu Euroopassa"
                                      )

                                color:
                                    aboutPage.secondaryTextColor

                                font.pixelSize:
                                    Theme.fontSizeExtraSmall
                            }
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 1
                        color: aboutPage.borderColor
                    }

                    /*
                     * Sovellus ja versio näkyvät vain kerran.
                     */

                    Label {
                        width: parent.width

                        text:
                            aboutPage.applicationName
                            + " "
                            + aboutPage.applicationVersion

                        color: aboutPage.auroraGreenColor

                        font.pixelSize: Theme.fontSizeLarge
                        font.bold: true

                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text:
                            "© 2026 "
                            + aboutPage.developerName

                        color: aboutPage.primaryTextColor
                        font.bold: true

                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                    }
                }
            }

            Item {
                width: 1
                height: Theme.paddingLarge
            }
        }
    }
}

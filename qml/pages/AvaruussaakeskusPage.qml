import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: centerPage

    allowedOrientations: Orientation.All

    readonly property color nightBlueColor: "#07111F"
    readonly property color cardBlueColor: "#0E1B2D"
    readonly property color borderColor: "#29445F"

    readonly property color auroraGreenColor: "#55E0A3"
    readonly property color auroraBlueColor: "#57C1E8"
    readonly property color auroraPurpleColor: "#8A5CFF"
    readonly property color warningColor: "#FFD166"

    readonly property color primaryTextColor: "#FFFFFF"
    readonly property color secondaryTextColor: "#B7C5D8"

    function openObservation(
            title,
            description,
            imageUrl,
            sourceUrl,
            information) {
        pageStack.push(
                    Qt.resolvedUrl(
                        "ObservationPage.qml"
                    ),
                    {
                        "pageTitle": title,
                        "pageDescription": description,
                        "imageUrl": imageUrl,
                        "sourcePageUrl": sourceUrl,
                        "informationText": information,
                        "sourceName":
                            "Ilmatieteen laitos"
                    }
                )
    }

    Rectangle {
        anchors.fill: parent
        color: centerPage.nightBlueColor

        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
            }

            height: Theme.paddingSmall
            color: centerPage.auroraBlueColor
        }
    }

    SilicaFlickable {
        id: flickable

        anchors.fill: parent

        contentHeight:
            contentColumn.height
            + Theme.paddingLarge

        clip: true

        VerticalScrollDecorator {
            flickable: flickable
        }

        Column {
            id: contentColumn

            width: parent.width
            spacing: Theme.paddingLarge

            PageHeader {
                title: qsTr("Avaruussääkeskus")

                description: qsTr(
                                 "Suomen avaruussää ja havainnot"
                             )
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Ajantasaiset avaruussääkuvat "
                          + "Ilmatieteen laitoksen ja "
                          + "MIRACLE-havaintoverkon "
                          + "palveluista."
                      )

                color: centerPage.secondaryTextColor

                font.pixelSize: Theme.fontSizeSmall

                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.Wrap
            }

            SectionHeader {
                text: qsTr("Revontulet")
            }

            /*
             * Revontulten todennäköisyys
             */

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                height: Theme.itemSizeHuge

                radius: Theme.paddingLarge
                color: centerPage.cardBlueColor

                border.width: 1
                border.color: centerPage.borderColor

                BackgroundItem {
                    anchors.fill: parent

                    onClicked: {
                        centerPage.openObservation(
                                    qsTr(
                                        "Revontulten "
                                        + "todennäköisyys"
                                    ),
                                    qsTr(
                                        "Geomagneettiseen "
                                        + "aktiivisuuteen "
                                        + "perustuva kartta"
                                    ),
                                    "https://space.fmi.fi/"
                                    + "MIRACLE/RWC/map-en.png",
                                    "https://rwc-finland.fmi.fi/"
                                    + "index.php/"
                                    + "revontulten-todennakoisyys/",
                                    qsTr(
                                        "Sininen kuvaa matalaa, "
                                        + "keltainen kohtalaista "
                                        + "ja punainen suurta "
                                        + "revontulien "
                                        + "todennäköisyyttä. "
                                        + "Musta tarkoittaa "
                                        + "puuttuvaa mittausta."
                                    )
                                )
                    }

                    Rectangle {
                        anchors {
                            left: parent.left
                            top: parent.top
                            bottom: parent.bottom
                        }

                        width: Theme.paddingSmall
                        color: centerPage.auroraGreenColor
                    }

                    Column {
                        x: Theme.horizontalPageMargin

                        anchors.verticalCenter:
                            parent.verticalCenter

                        width:
                            parent.width
                            - 2 * Theme.horizontalPageMargin
                            - Theme.itemSizeSmall

                        spacing: Theme.paddingSmall

                        Label {
                            width: parent.width

                            text: qsTr(
                                      "Revontulten "
                                      + "todennäköisyys"
                                  )

                            color: centerPage.primaryTextColor

                            font.pixelSize:
                                Theme.fontSizeMedium

                            font.bold: true
                            wrapMode: Text.Wrap
                        }

                        Label {
                            width: parent.width

                            text: qsTr(
                                      "Suomen aktiivisuuskartta"
                                  )

                            color:
                                centerPage.secondaryTextColor

                            font.pixelSize:
                                Theme.fontSizeExtraSmall
                        }
                    }

                    Label {
                        anchors {
                            right: parent.right
                            rightMargin:
                                Theme.horizontalPageMargin

                            verticalCenter:
                                parent.verticalCenter
                        }

                        text: "›"
                        color: centerPage.auroraGreenColor
                        font.pixelSize: Theme.fontSizeHuge
                    }
                }
            }

            /*
             * Tunnin ennuste
             */

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                height: Theme.itemSizeHuge

                radius: Theme.paddingLarge
                color: centerPage.cardBlueColor

                border.width: 1
                border.color: centerPage.borderColor

                BackgroundItem {
                    anchors.fill: parent

                    onClicked: {
                        centerPage.openObservation(
                                    qsTr(
                                        "Aktiivisuusennuste"
                                    ),
                                    qsTr(
                                        "Seuraavan tunnin ennuste"
                                    ),
                                    "https://space.fmi.fi/"
                                    + "~avs/uudet_nettisivut/"
                                    + "aktiivisuusennuste_"
                                    + "rajattu.png",
                                    "https://rwc-finland.fmi.fi/",
                                    qsTr(
                                        "Aurinkotuulimittauksiin "
                                        + "perustuva "
                                        + "geomagneettisen "
                                        + "aktiivisuuden ennuste "
                                        + "seuraavalle tunnille."
                                    )
                                )
                    }

                    Rectangle {
                        anchors {
                            left: parent.left
                            top: parent.top
                            bottom: parent.bottom
                        }

                        width: Theme.paddingSmall
                        color: centerPage.warningColor
                    }

                    Column {
                        x: Theme.horizontalPageMargin

                        anchors.verticalCenter:
                            parent.verticalCenter

                        width:
                            parent.width
                            - 2 * Theme.horizontalPageMargin
                            - Theme.itemSizeSmall

                        spacing: Theme.paddingSmall

                        Label {
                            width: parent.width

                            text: qsTr(
                                      "Aktiivisuusennuste"
                                  )

                            color: centerPage.primaryTextColor

                            font.pixelSize:
                                Theme.fontSizeMedium

                            font.bold: true
                        }

                        Label {
                            width: parent.width

                            text: qsTr(
                                      "Seuraavan tunnin "
                                      + "geomagneettinen aktiivisuus"
                                  )

                            color:
                                centerPage.secondaryTextColor

                            font.pixelSize:
                                Theme.fontSizeExtraSmall

                            wrapMode: Text.Wrap
                        }
                    }

                    Label {
                        anchors {
                            right: parent.right
                            rightMargin:
                                Theme.horizontalPageMargin

                            verticalCenter:
                                parent.verticalCenter
                        }

                        text: "›"
                        color: centerPage.warningColor
                        font.pixelSize: Theme.fontSizeHuge
                    }
                }
            }

            /*
             * Muonion kamera
             */

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                height: Theme.itemSizeHuge

                radius: Theme.paddingLarge
                color: centerPage.cardBlueColor

                border.width: 1
                border.color: centerPage.borderColor

                BackgroundItem {
                    anchors.fill: parent

                    onClicked: {
                        centerPage.openObservation(
                                    qsTr(
                                        "Muonion revontulikamera"
                                    ),
                                    qsTr(
                                        "Koko taivaan "
                                        + "kameran uusin kuva"
                                    ),
                                    "https://space.fmi.fi/"
                                    + "MIRACLE/RWC/"
                                    + "latest_MUO.jpg",
                                    "https://rwc-finland.fmi.fi/"
                                    + "index.php/"
                                    + "revontulikameroiden-kuvat/",
                                    qsTr(
                                        "Kuva ei päivity "
                                        + "valoisaan aikaan. "
                                        + "Kesäkaudella kuva voi "
                                        + "olla pitkään "
                                        + "muuttumattomana."
                                    )
                                )
                    }

                    Rectangle {
                        anchors {
                            left: parent.left
                            top: parent.top
                            bottom: parent.bottom
                        }

                        width: Theme.paddingSmall
                        color: centerPage.auroraBlueColor
                    }

                    Column {
                        x: Theme.horizontalPageMargin

                        anchors.verticalCenter:
                            parent.verticalCenter

                        width:
                            parent.width
                            - 2 * Theme.horizontalPageMargin
                            - Theme.itemSizeSmall

                        spacing: Theme.paddingSmall

                        Label {
                            width: parent.width

                            text: qsTr(
                                      "Muonion revontulikamera"
                                  )

                            color: centerPage.primaryTextColor

                            font.pixelSize:
                                Theme.fontSizeMedium

                            font.bold: true
                        }

                        Label {
                            width: parent.width

                            text: qsTr(
                                      "Uusin koko taivaan kuva"
                                  )

                            color:
                                centerPage.secondaryTextColor

                            font.pixelSize:
                                Theme.fontSizeExtraSmall
                        }
                    }

                    Label {
                        anchors {
                            right: parent.right
                            rightMargin:
                                Theme.horizontalPageMargin

                            verticalCenter:
                                parent.verticalCenter
                        }

                        text: "›"
                        color: centerPage.auroraBlueColor
                        font.pixelSize: Theme.fontSizeHuge
                    }
                }
            }

            SectionHeader {
                text: qsTr("Magneettiset havainnot")
            }

            /*
             * Nurmijärven K-luku
             */

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                height: Theme.itemSizeHuge

                radius: Theme.paddingLarge
                color: centerPage.cardBlueColor

                border.width: 1
                border.color: centerPage.borderColor

                BackgroundItem {
                    anchors.fill: parent

                    onClicked: {
                        centerPage.openObservation(
                                    qsTr("Nurmijärven K-luku"),
                                    qsTr(
                                        "Paikallinen "
                                        + "geomagneettinen indeksi"
                                    ),
                                    "https://space.fmi.fi/"
                                    + "image/realtime/K/"
                                    + "NUR_QUASI_K1.png",
                                    "https://rwc-finland.fmi.fi/"
                                    + "index.php/"
                                    + "magneettisia-tunnuslukuja/",
                                    qsTr(
                                        "K-luku kuvaa "
                                        + "paikallisten "
                                        + "magneettisten häiriöiden "
                                        + "voimakkuutta asteikolla "
                                        + "0–9."
                                    )
                                )
                    }

                    Rectangle {
                        anchors {
                            left: parent.left
                            top: parent.top
                            bottom: parent.bottom
                        }

                        width: Theme.paddingSmall
                        color: centerPage.auroraPurpleColor
                    }

                    Column {
                        x: Theme.horizontalPageMargin

                        anchors.verticalCenter:
                            parent.verticalCenter

                        width:
                            parent.width
                            - 2 * Theme.horizontalPageMargin
                            - Theme.itemSizeSmall

                        spacing: Theme.paddingSmall

                        Label {
                            width: parent.width

                            text: qsTr("Nurmijärven K-luku")

                            color: centerPage.primaryTextColor

                            font.pixelSize:
                                Theme.fontSizeMedium

                            font.bold: true
                        }

                        Label {
                            width: parent.width

                            text: qsTr(
                                      "Paikalliset magneettiset "
                                      + "häiriöt asteikolla 0–9"
                                  )

                            color:
                                centerPage.secondaryTextColor

                            font.pixelSize:
                                Theme.fontSizeExtraSmall

                            wrapMode: Text.Wrap
                        }
                    }

                    Label {
                        anchors {
                            right: parent.right
                            rightMargin:
                                Theme.horizontalPageMargin

                            verticalCenter:
                                parent.verticalCenter
                        }

                        text: "›"
                        color: centerPage.auroraPurpleColor
                        font.pixelSize: Theme.fontSizeHuge
                    }
                }
            }

            /*
             * Induktiovirrat
             */

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                height: Theme.itemSizeHuge

                radius: Theme.paddingLarge
                color: centerPage.cardBlueColor

                border.width: 1
                border.color: centerPage.borderColor

                BackgroundItem {
                    anchors.fill: parent

                    onClicked: {
                        centerPage.openObservation(
                                    qsTr("Induktiovirrat"),
                                    qsTr(
                                        "Mallinnettu Suomen "
                                        + "sähköverkko"
                                    ),
                                    "https://space.fmi.fi/"
                                    + "image/realtime/SSA/"
                                    + "sumgic_FI_RWC_SSA.png",
                                    "https://rwc-finland.fmi.fi/"
                                    + "index.php/gic-nowcast/",
                                    qsTr(
                                        "Kuva esittää "
                                        + "geomagneettisesti "
                                        + "indusoituneiden virtojen "
                                        + "arvioitua vaihtelua "
                                        + "Suomen sähköverkkomallissa."
                                    )
                                )
                    }

                    Rectangle {
                        anchors {
                            left: parent.left
                            top: parent.top
                            bottom: parent.bottom
                        }

                        width: Theme.paddingSmall
                        color: centerPage.warningColor
                    }

                    Column {
                        x: Theme.horizontalPageMargin

                        anchors.verticalCenter:
                            parent.verticalCenter

                        width:
                            parent.width
                            - 2 * Theme.horizontalPageMargin
                            - Theme.itemSizeSmall

                        spacing: Theme.paddingSmall

                        Label {
                            width: parent.width

                            text: qsTr("Induktiovirrat")

                            color: centerPage.primaryTextColor

                            font.pixelSize:
                                Theme.fontSizeMedium

                            font.bold: true
                        }

                        Label {
                            width: parent.width

                            text: qsTr(
                                      "Geomagneettisesti "
                                      + "indusoituneet virrat"
                                  )

                            color:
                                centerPage.secondaryTextColor

                            font.pixelSize:
                                Theme.fontSizeExtraSmall
                        }
                    }

                    Label {
                        anchors {
                            right: parent.right
                            rightMargin:
                                Theme.horizontalPageMargin

                            verticalCenter:
                                parent.verticalCenter
                        }

                        text: "›"
                        color: centerPage.warningColor
                        font.pixelSize: Theme.fontSizeHuge
                    }
                }
            }

            SectionHeader {
                text: qsTr("Ionosfääri ja Aurinko")
            }

            /*
             * Ionosfääri
             */

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                height: Theme.itemSizeHuge

                radius: Theme.paddingLarge
                color: centerPage.cardBlueColor

                border.width: 1
                border.color: centerPage.borderColor

                BackgroundItem {
                    anchors.fill: parent

                    onClicked: {
                        centerPage.openObservation(
                                    qsTr("Ionosfääri"),
                                    qsTr(
                                        "Elektronipitoisuuskartta"
                                    ),
                                    "https://space.fmi.fi/"
                                    + "MIRACLE/RWC/"
                                    + "tec-map-fi.png",
                                    "https://rwc-finland.fmi.fi/"
                                    + "index.php/ionosfaari/",
                                    qsTr(
                                        "Kartta esittää "
                                        + "korkeussuunnassa "
                                        + "yhteenlaskettua "
                                        + "ilmakehän vapaiden "
                                        + "elektronien määrää."
                                    )
                                )
                    }

                    Rectangle {
                        anchors {
                            left: parent.left
                            top: parent.top
                            bottom: parent.bottom
                        }

                        width: Theme.paddingSmall
                        color: centerPage.auroraBlueColor
                    }

                    Column {
                        x: Theme.horizontalPageMargin

                        anchors.verticalCenter:
                            parent.verticalCenter

                        width:
                            parent.width
                            - 2 * Theme.horizontalPageMargin
                            - Theme.itemSizeSmall

                        spacing: Theme.paddingSmall

                        Label {
                            width: parent.width

                            text: qsTr("Ionosfääri")

                            color: centerPage.primaryTextColor

                            font.pixelSize:
                                Theme.fontSizeMedium

                            font.bold: true
                        }

                        Label {
                            width: parent.width

                            text: qsTr(
                                      "Elektronipitoisuuskartta"
                                  )

                            color:
                                centerPage.secondaryTextColor

                            font.pixelSize:
                                Theme.fontSizeExtraSmall
                        }
                    }

                    Label {
                        anchors {
                            right: parent.right
                            rightMargin:
                                Theme.horizontalPageMargin

                            verticalCenter:
                                parent.verticalCenter
                        }

                        text: "›"
                        color: centerPage.auroraBlueColor
                        font.pixelSize: Theme.fontSizeHuge
                    }
                }
            }

            /*
             * Aurinko
             */

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                height: Theme.itemSizeHuge

                radius: Theme.paddingLarge
                color: centerPage.cardBlueColor

                border.width: 1
                border.color: centerPage.borderColor

                BackgroundItem {
                    anchors.fill: parent

                    onClicked: {
                        centerPage.openObservation(
                                    qsTr("Aurinko"),
                                    qsTr(
                                        "SDO 193 Å "
                                        + "-havaintokuva"
                                    ),
                                    "https://space.fmi.fi/"
                                    + "~avs/sun/sdo/193/"
                                    + "latest.jpg",
                                    "https://rwc-finland.fmi.fi/",
                                    qsTr(
                                        "Auringon kuva "
                                        + "193 ångströmin "
                                        + "aallonpituudella. "
                                        + "Tummat alueet liittyvät "
                                        + "koronan aukkoihin ja "
                                        + "vaaleat alueet "
                                        + "aktiivisiin alueisiin."
                                    )
                                )
                    }

                    Rectangle {
                        anchors {
                            left: parent.left
                            top: parent.top
                            bottom: parent.bottom
                        }

                        width: Theme.paddingSmall
                        color: centerPage.warningColor
                    }

                    Column {
                        x: Theme.horizontalPageMargin

                        anchors.verticalCenter:
                            parent.verticalCenter

                        width:
                            parent.width
                            - 2 * Theme.horizontalPageMargin
                            - Theme.itemSizeSmall

                        spacing: Theme.paddingSmall

                        Label {
                            width: parent.width

                            text: qsTr("Aurinko")

                            color: centerPage.primaryTextColor

                            font.pixelSize:
                                Theme.fontSizeMedium

                            font.bold: true
                        }

                        Label {
                            width: parent.width

                            text: qsTr(
                                      "SDO 193 Å "
                                      + "-havaintokuva"
                                  )

                            color:
                                centerPage.secondaryTextColor

                            font.pixelSize:
                                Theme.fontSizeExtraSmall
                        }
                    }

                    Label {
                        anchors {
                            right: parent.right
                            rightMargin:
                                Theme.horizontalPageMargin

                            verticalCenter:
                                parent.verticalCenter
                        }

                        text: "›"
                        color: centerPage.warningColor
                        font.pixelSize: Theme.fontSizeHuge
                    }
                }
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Tietolähde: Ilmatieteen laitoksen "
                          + "Avaruussääkeskus ja "
                          + "MIRACLE-havaintoverkko."
                      )

                color: centerPage.secondaryTextColor

                font.pixelSize:
                    Theme.fontSizeExtraSmall

                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.Wrap
            }

            Item {
                width: 1
                height: Theme.paddingLarge
            }
        }
    }
}

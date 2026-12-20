import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: auroraFinlandPage

    allowedOrientations: Orientation.All

    readonly property string fmiPageUrl:
        "https://www.ilmatieteenlaitos.fi/"
        + "revontulet-ja-avaruussaa"

    readonly property string activityMapUrl:
        "https://cdn.fmi.fi/"
        + "weather-observations/products/"
        + "magnetic-disturbance-observations/"
        + "map-latest-fi.png"

    readonly property color nightBlueColor: "#07111F"
    readonly property color cardBlueColor: "#0E1B2D"
    readonly property color cardHighlightColor: "#14283D"
    readonly property color borderColor: "#29445F"

    readonly property color auroraGreenColor: "#55E0A3"
    readonly property color auroraBlueColor: "#57C1E8"
    readonly property color warningColor: "#FFD166"
    readonly property color strongActivityColor: "#FF6B7A"

    readonly property color primaryTextColor: "#FFFFFF"
    readonly property color secondaryTextColor: "#B7C5D8"

    property bool imageLoading: false
    property bool imageAvailable: false
    property bool imageFailed: false

    property string lastUpdateText:
        qsTr("Ei vielä päivitetty")

    function refreshedMapUrl() {
        return activityMapUrl
                + "?t="
                + new Date().getTime()
    }

    function refreshMap() {
        imageLoading = true
        imageAvailable = false
        imageFailed = false

        activityMap.source = ""
        activityMap.source = refreshedMapUrl()

        lastUpdateText = Qt.formatDateTime(
                    new Date(),
                    "dd.MM.yyyy hh:mm"
                )
    }

    function openFmiPage() {
        Qt.openUrlExternally(fmiPageUrl)
    }

    Rectangle {
        anchors.fill: parent
        color: auroraFinlandPage.nightBlueColor

        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
            }

            height: Theme.paddingSmall
            color: auroraFinlandPage.auroraBlueColor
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
                text: qsTr("Päivitä aktiivisuuskartta")

                onClicked: {
                    auroraFinlandPage.refreshMap()
                }
            }

            MenuItem {
                text: qsTr(
                          "Avaa Ilmatieteen laitoksen sivu"
                      )

                onClicked: {
                    auroraFinlandPage.openFmiPage()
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
                title: qsTr("Revontulet Suomessa")
                description: qsTr(
                                 "Ilmatieteen laitoksen "
                                 + "aktiivisuuskartta"
                             )
            }

            /*
             * Johdanto
             */

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    introductionColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: auroraFinlandPage.cardBlueColor

                border.width: 1
                border.color:
                    auroraFinlandPage.auroraBlueColor

                Column {
                    id: introductionColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text: qsTr("Aktiivisuus nyt")

                        color:
                            auroraFinlandPage.auroraGreenColor

                        font.pixelSize: Theme.fontSizeLarge
                        font.bold: true

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Kartta esittää Suomen "
                                  + "geomagneettisen aktiivisuuden "
                                  + "viimeisimpien mittausten "
                                  + "perusteella."
                              )

                        color:
                            auroraFinlandPage
                            .secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }
                }
            }

            /*
             * Aktiivisuuskartta
             */

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    Math.max(
                        Theme.itemSizeHuge * 3.8,
                        mapColumn.height
                        + 2 * Theme.paddingLarge
                    )

                radius: Theme.paddingLarge
                color: auroraFinlandPage.cardBlueColor

                border.width: 1
                border.color:
                    auroraFinlandPage.borderColor

                clip: true

                Column {
                    id: mapColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Item {
                        width: parent.width
                        height: Theme.itemSizeHuge * 3.15

                        Image {
                            id: activityMap

                            anchors.fill: parent

                            fillMode: Image.PreserveAspectFit
                            smooth: true
                            asynchronous: true
                            cache: false

                            onStatusChanged: {
                                if (status === Image.Loading) {
                                    auroraFinlandPage
                                    .imageLoading = true

                                    auroraFinlandPage
                                    .imageAvailable = false

                                    auroraFinlandPage
                                    .imageFailed = false
                                } else if (status
                                           === Image.Ready) {
                                    auroraFinlandPage
                                    .imageLoading = false

                                    auroraFinlandPage
                                    .imageAvailable = true

                                    auroraFinlandPage
                                    .imageFailed = false
                                } else if (status
                                           === Image.Error) {
                                    auroraFinlandPage
                                    .imageLoading = false

                                    auroraFinlandPage
                                    .imageAvailable = false

                                    auroraFinlandPage
                                    .imageFailed = true

                                    console.warn(
                                                "FMI-karttaa "
                                                + "ei voitu "
                                                + "ladata:",
                                                source
                                            )
                                }
                            }
                        }

                        BusyIndicator {
                            anchors.centerIn: parent

                            running:
                                auroraFinlandPage.imageLoading

                            size: BusyIndicatorSize.Large
                        }

                        Column {
                            anchors {
                                left: parent.left
                                right: parent.right
                                verticalCenter:
                                    parent.verticalCenter
                            }

                            spacing: Theme.paddingMedium

                            visible:
                                auroraFinlandPage.imageFailed

                            Label {
                                width: parent.width

                                text: qsTr(
                                          "Aktiivisuuskarttaa "
                                          + "ei voitu ladata"
                                      )

                                color:
                                    auroraFinlandPage
                                    .strongActivityColor

                                font.pixelSize:
                                    Theme.fontSizeLarge

                                font.bold: true

                                horizontalAlignment:
                                    Text.AlignHCenter

                                wrapMode: Text.Wrap
                            }

                            Label {
                                x: Theme.paddingLarge
                                width: parent.width - 2 * x

                                text: qsTr(
                                          "Tarkista verkkoyhteys "
                                          + "tai avaa tiedot "
                                          + "Ilmatieteen laitoksen "
                                          + "verkkosivulla."
                                      )

                                color:
                                    auroraFinlandPage
                                    .secondaryTextColor

                                font.pixelSize:
                                    Theme.fontSizeSmall

                                horizontalAlignment:
                                    Text.AlignHCenter

                                wrapMode: Text.Wrap
                            }

                            Button {
                                anchors.horizontalCenter:
                                    parent.horizontalCenter

                                text: qsTr("Yritä uudelleen")

                                onClicked: {
                                    auroraFinlandPage
                                    .refreshMap()
                                }
                            }
                        }
                    }

                    Label {
                        width: parent.width

                        text:
                            qsTr("Päivitetty")
                            + ": "
                            + auroraFinlandPage
                              .lastUpdateText

                        color:
                            auroraFinlandPage
                            .secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeExtraSmall

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }
                }
            }

            /*
             * Kartan selite
             */

            SectionHeader {
                text: qsTr("Kartan selite")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    legendColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: auroraFinlandPage.cardBlueColor

                border.width: 1
                border.color:
                    auroraFinlandPage.borderColor

                Column {
                    id: legendColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Row {
                        width: parent.width
                        spacing: Theme.paddingMedium

                        Rectangle {
                            width: Theme.paddingLarge
                            height: width
                            radius: width / 2

                            color:
                                auroraFinlandPage
                                .strongActivityColor
                        }

                        Label {
                            width:
                                parent.width
                                - Theme.paddingLarge
                                - parent.spacing

                            anchors.verticalCenter:
                                parent.verticalCenter

                            text: qsTr(
                                      "Revontulet todennäköisiä"
                                  )

                            color:
                                auroraFinlandPage
                                .primaryTextColor

                            wrapMode: Text.Wrap
                        }
                    }

                    Row {
                        width: parent.width
                        spacing: Theme.paddingMedium

                        Rectangle {
                            width: Theme.paddingLarge
                            height: width

                            color:
                                auroraFinlandPage
                                .warningColor
                        }

                        Label {
                            width:
                                parent.width
                                - Theme.paddingLarge
                                - parent.spacing

                            anchors.verticalCenter:
                                parent.verticalCenter

                            text: qsTr(
                                      "Revontulet mahdollisia"
                                  )

                            color:
                                auroraFinlandPage
                                .primaryTextColor

                            wrapMode: Text.Wrap
                        }
                    }

                    Row {
                        width: parent.width
                        spacing: Theme.paddingMedium

                        Rectangle {
                            width: Theme.paddingLarge
                            height: width
                            radius: width / 2

                            color:
                                auroraFinlandPage
                                .auroraBlueColor
                        }

                        Label {
                            width:
                                parent.width
                                - Theme.paddingLarge
                                - parent.spacing

                            anchors.verticalCenter:
                                parent.verticalCenter

                            text: qsTr(
                                      "Revontulet "
                                      + "epätodennäköisiä"
                                  )

                            color:
                                auroraFinlandPage
                                .primaryTextColor

                            wrapMode: Text.Wrap
                        }
                    }

                    Row {
                        width: parent.width
                        spacing: Theme.paddingMedium

                        Rectangle {
                            width: Theme.paddingLarge
                            height: width
                            radius: width / 2

                            color: "#000000"

                            border.width: 1
                            border.color:
                                auroraFinlandPage
                                .secondaryTextColor
                        }

                        Label {
                            width:
                                parent.width
                                - Theme.paddingLarge
                                - parent.spacing

                            anchors.verticalCenter:
                                parent.verticalCenter

                            text: qsTr(
                                      "Viimeisin mittaus puuttuu"
                                  )

                            color:
                                auroraFinlandPage
                                .primaryTextColor

                            wrapMode: Text.Wrap
                        }
                    }
                }
            }

            /*
             * Tulkintaohje
             */

            SectionHeader {
                text: qsTr("Miten karttaa tulkitaan?")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    interpretationColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color:
                    auroraFinlandPage.cardHighlightColor

                border.width: 1
                border.color:
                    auroraFinlandPage.borderColor

                Column {
                    id: interpretationColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Kartta kuvaa magneettista "
                                  + "aktiivisuutta, ei suoraan "
                                  + "pilvisyyttä tai revontulien "
                                  + "näkyvyyttä havaintopaikalla."
                              )

                        color:
                            auroraFinlandPage
                            .primaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Revontulien näkeminen "
                                  + "edellyttää lisäksi riittävän "
                                  + "pimeää ja mahdollisimman "
                                  + "pilvetöntä taivasta."
                              )

                        color:
                            auroraFinlandPage
                            .secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Mittaus voi puuttua yksittäiseltä "
                                  + "asemalta tiedonsiirto- tai "
                                  + "havaintokatkoksen vuoksi."
                              )

                        color:
                            auroraFinlandPage
                            .secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }
                }
            }

            /*
             * Toiminnot
             */

            Button {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                text: qsTr("Päivitä kartta")

                onClicked: {
                    auroraFinlandPage.refreshMap()
                }
            }

            Button {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                text: qsTr(
                          "Avaa Ilmatieteen laitoksen sivu"
                      )

                onClicked: {
                    auroraFinlandPage.openFmiPage()
                }
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Tietolähde: Ilmatieteen laitos. "
                          + "Sovellus ei takaa ulkopuolisen "
                          + "palvelun saatavuutta."
                      )

                color:
                    auroraFinlandPage.secondaryTextColor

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

    Component.onCompleted: {
        auroraFinlandPage.refreshMap()
    }
}

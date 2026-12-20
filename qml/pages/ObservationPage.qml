import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: observationPage

    allowedOrientations: Orientation.All

    property string pageTitle: qsTr("Havainto")
    property string pageDescription: ""
    property string imageUrl: ""
    property string sourcePageUrl: ""
    property string informationText: ""
    property string sourceName:
        qsTr("Ilmatieteen laitos")

    property bool imageLoading: false
    property bool imageAvailable: false
    property bool imageFailed: false

    property string updatedText:
        qsTr("Ei vielä päivitetty")

    readonly property color nightBlueColor: "#07111F"
    readonly property color cardBlueColor: "#0E1B2D"
    readonly property color cardHighlightColor: "#14283D"
    readonly property color borderColor: "#29445F"

    readonly property color auroraGreenColor: "#55E0A3"
    readonly property color auroraBlueColor: "#57C1E8"
    readonly property color errorColor: "#FF6B7A"

    readonly property color primaryTextColor: "#FFFFFF"
    readonly property color secondaryTextColor: "#B7C5D8"

    function refreshedUrl() {
        if (imageUrl.length === 0) {
            return ""
        }

        return imageUrl
                + "?t="
                + new Date().getTime()
    }

    function refreshImage() {
        if (imageUrl.length === 0) {
            imageFailed = true
            return
        }

        imageLoading = true
        imageAvailable = false
        imageFailed = false

        observationImage.source = ""
        observationImage.source = refreshedUrl()

        updatedText = Qt.formatDateTime(
                    new Date(),
                    "dd.MM.yyyy hh:mm"
                )
    }

    function openSourcePage() {
        if (sourcePageUrl.length === 0) {
            return
        }

        Qt.openUrlExternally(sourcePageUrl)
    }

    Rectangle {
        anchors.fill: parent
        color: observationPage.nightBlueColor

        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
            }

            height: Theme.paddingSmall
            color: observationPage.auroraBlueColor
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
                text: qsTr("Päivitä kuva")

                onClicked: {
                    observationPage.refreshImage()
                }
            }

            MenuItem {
                text: qsTr("Avaa alkuperäinen palvelu")

                enabled:
                    observationPage.sourcePageUrl.length > 0

                onClicked: {
                    observationPage.openSourcePage()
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
                title: observationPage.pageTitle
                description:
                    observationPage.pageDescription
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    Math.max(
                        Theme.itemSizeHuge * 3.8,
                        imageContainer.height
                        + 2 * Theme.paddingLarge
                    )

                radius: Theme.paddingLarge
                color: observationPage.cardBlueColor

                border.width: 1
                border.color:
                    observationPage.imageAvailable
                    ? observationPage.auroraGreenColor
                    : observationPage.borderColor

                clip: true

                Item {
                    id: imageContainer

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    height: Theme.itemSizeHuge * 3.4

                    Image {
                        id: observationImage

                        anchors.fill: parent

                        asynchronous: true
                        cache: false
                        smooth: true

                        fillMode: Image.PreserveAspectFit

                        onStatusChanged: {
                            if (status === Image.Loading) {
                                observationPage.imageLoading =
                                        true

                                observationPage.imageAvailable =
                                        false

                                observationPage.imageFailed =
                                        false
                            } else if (status === Image.Ready) {
                                observationPage.imageLoading =
                                        false

                                observationPage.imageAvailable =
                                        true

                                observationPage.imageFailed =
                                        false
                            } else if (status === Image.Error) {
                                observationPage.imageLoading =
                                        false

                                observationPage.imageAvailable =
                                        false

                                observationPage.imageFailed =
                                        true

                                console.warn(
                                            "Kuvaa ei voitu "
                                            + "ladata:",
                                            source
                                        )
                            }
                        }
                    }

                    BusyIndicator {
                        anchors.centerIn: parent

                        running:
                            observationPage.imageLoading

                        size: BusyIndicatorSize.Large
                    }

                    Column {
                        anchors {
                            left: parent.left
                            right: parent.right
                            verticalCenter:
                                parent.verticalCenter
                        }

                        visible:
                            observationPage.imageFailed

                        spacing: Theme.paddingMedium

                        Label {
                            width: parent.width

                            text: qsTr(
                                      "Kuvaa ei voitu ladata"
                                  )

                            color:
                                observationPage.errorColor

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
                                      "Tarkista verkkoyhteys. "
                                      + "Kuva ei välttämättä "
                                      + "päivity päivänvalossa "
                                      + "tai kesäkaudella."
                                  )

                            color:
                                observationPage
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
                                observationPage
                                .refreshImage()
                            }
                        }
                    }
                }
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text:
                    qsTr("Päivitetty")
                    + ": "
                    + observationPage.updatedText

                color:
                    observationPage.secondaryTextColor

                font.pixelSize:
                    Theme.fontSizeExtraSmall

                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.Wrap
            }

            SectionHeader {
                text: qsTr("Tietoa havainnosta")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    informationColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color:
                    observationPage.cardHighlightColor

                border.width: 1
                border.color:
                    observationPage.borderColor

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

                        text:
                            observationPage
                            .informationText

                        color:
                            observationPage.primaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text:
                            qsTr("Tietolähde")
                            + ": "
                            + observationPage.sourceName

                        color:
                            observationPage
                            .secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeExtraSmall

                        wrapMode: Text.Wrap
                    }
                }
            }

            Button {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                text: qsTr("Päivitä kuva")

                onClicked: {
                    observationPage.refreshImage()
                }
            }

            Button {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                text: qsTr("Avaa alkuperäinen palvelu")

                enabled:
                    observationPage.sourcePageUrl.length > 0

                onClicked: {
                    observationPage.openSourcePage()
                }
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                text: qsTr(
                          "Ulkoisen palvelun kuva voi olla "
                          + "tilapäisesti poissa käytöstä."
                      )

                color:
                    observationPage.secondaryTextColor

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
        observationPage.refreshImage()
    }
}

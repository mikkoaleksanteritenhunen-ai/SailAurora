import QtQuick 2.6
import Sailfish.Silica 1.0
import Sailfish.WebView 1.0

Page {
    id: rIndexPage

    allowedOrientations: Orientation.All

    readonly property string rIndexUrl:
        "https://space.fmi.fi/MIRACLE/RWC/r-index/"

    readonly property string informationUrl:
        "https://rwc-finland.fmi.fi/index.php/"
        + "revontulten-todennakoisyys/"

    readonly property color nightBlueColor: "#07111F"
    readonly property color cardBlueColor: "#0E1B2D"
    readonly property color auroraGreenColor: "#55E0A3"
    readonly property color auroraBlueColor: "#57C1E8"
    readonly property color errorColor: "#FF6B7A"
    readonly property color primaryTextColor: "#FFFFFF"
    readonly property color secondaryTextColor: "#B7C5D8"

    property bool pageLoaded: false
    property bool loadFailed: false

    function reloadPage() {
        loadFailed = false
        pageLoaded = false

        /*
         * Välimuistin ohittava aikaleima.
         */

        webView.url =
                rIndexPage.rIndexUrl
                + "?t="
                + new Date().getTime()
    }

    function openExternally(url) {
        var address =
                String(url || "").trim()

        if (address.length === 0) {
            return
        }

        Qt.openUrlExternally(address)
    }

    Rectangle {
        anchors.fill: parent
        color: rIndexPage.nightBlueColor

        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
            }

            height: Theme.paddingSmall
            color: rIndexPage.auroraBlueColor
        }
    }

    /*
     * Otsikko pidetään WebView-elementin päällä.
     */

    PageHeader {
        id: pageHeader

        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
        }

        title: qsTr("R-indeksi")

        description:
            qsTr("Revontulten todennäköisyys")
    }

    /*
     * WebView näyttää R-indeksin varsinaisen
     * interaktiivisen näkymän sovelluksen sisällä.
     */

    WebView {
        id: webView

        anchors {
            left: parent.left
            right: parent.right
            top: pageHeader.bottom
            bottom: statusArea.top
        }

        url: rIndexPage.rIndexUrl

        /*
         * Valkoinen tausta sopii alkuperäisen
         * R-indeksisivun kaavioihin.
         */

        Rectangle {
            anchors.fill: parent
            color: "#FFFFFF"
            z: -1
        }

        onLoadingChanged: {
            /*
             * Sailfish WebView -versioiden välillä
             * loadingChanged-signaalin tarkka tietotyyppi
             * voi vaihdella. Päivitetään tässä vain
             * yleinen lataustila.
             */

            if (!loading) {
                rIndexPage.pageLoaded = true
                rIndexPage.loadFailed = false

                console.log(
                            "R-indeksisivu ladattu:",
                            webView.url
                        )
            }
        }
    }

    /*
     * Latauksen aikainen peite.
     */

    Rectangle {
        anchors {
            left: webView.left
            right: webView.right
            top: webView.top
            bottom: webView.bottom
        }

        visible:
            webView.loading
            && !rIndexPage.pageLoaded

        color: rIndexPage.nightBlueColor

        Column {
            anchors.centerIn: parent
            width:
                parent.width
                - 2 * Theme.horizontalPageMargin

            spacing: Theme.paddingMedium

            BusyIndicator {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                running: parent.parent.visible
                size: BusyIndicatorSize.Large
            }

            Label {
                width: parent.width

                text:
                    qsTr(
                        "Ladataan R-indeksin karttaa "
                        + "ja aikasarjaa..."
                      )

                color: rIndexPage.primaryTextColor

                horizontalAlignment:
                    Text.AlignHCenter

                wrapMode: Text.Wrap
            }
        }
    }

    /*
     * Virhepeite voidaan näyttää myöhemmin myös
     * WebViewn tarkemmasta virhesignaalista.
     */

    Rectangle {
        anchors {
            left: webView.left
            right: webView.right
            top: webView.top
            bottom: webView.bottom
        }

        visible: rIndexPage.loadFailed
        color: rIndexPage.nightBlueColor

        Column {
            anchors.centerIn: parent

            width:
                parent.width
                - 2 * Theme.horizontalPageMargin

            spacing: Theme.paddingLarge

            Label {
                width: parent.width

                text: qsTr(
                          "R-indeksinäkymää ei voitu ladata."
                      )

                color: rIndexPage.errorColor

                font.pixelSize:
                    Theme.fontSizeLarge

                font.bold: true

                horizontalAlignment:
                    Text.AlignHCenter

                wrapMode: Text.Wrap
            }

            Label {
                width: parent.width

                text: qsTr(
                          "Tarkista verkkoyhteys ja yritä "
                          + "ladata näkymä uudelleen."
                      )

                color:
                    rIndexPage.secondaryTextColor

                horizontalAlignment:
                    Text.AlignHCenter

                wrapMode: Text.Wrap
            }

            Button {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                text: qsTr("Yritä uudelleen")

                onClicked: {
                    rIndexPage.reloadPage()
                }
            }
        }
    }

    /*
     * Alapalkki.
     */

    Rectangle {
        id: statusArea

        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }

        height:
            statusColumn.height
            + 2 * Theme.paddingSmall

        color: rIndexPage.cardBlueColor

        Column {
            id: statusColumn

            x: Theme.paddingMedium
            y: Theme.paddingSmall

            width:
                parent.width
                - 2 * Theme.paddingMedium

            spacing: Theme.paddingSmall

            Label {
                width: parent.width

                text:
                    webView.loading
                    ? qsTr("Ladataan ajantasaista näkymää")
                    : qsTr("R-indeksi · 24 tunnin aikasarja")

                color:
                    webView.loading
                    ? rIndexPage.secondaryTextColor
                    : rIndexPage.auroraGreenColor

                font.pixelSize:
                    Theme.fontSizeExtraSmall

                horizontalAlignment:
                    Text.AlignHCenter

                elide: Text.ElideRight
            }
        }
    }

    PullDownMenu {
        MenuItem {
            text: qsTr("Päivitä R-indeksi")

            enabled: !webView.loading

            onClicked: {
                rIndexPage.reloadPage()
            }
        }

        MenuItem {
            text: qsTr("Avaa selaimessa")

            onClicked: {
                rIndexPage.openExternally(
                            rIndexPage.rIndexUrl
                        )
            }
        }

        MenuItem {
            text: qsTr(
                      "Avaa Avaruussääkeskuksen lähdesivu"
                  )

            onClicked: {
                rIndexPage.openExternally(
                            rIndexPage.informationUrl
                        )
            }
        }
    }

    Component.onCompleted: {
        console.log(
                    "Avataan sovelluksen sisäinen "
                    + "R-indeksinäkymä:",
                    rIndexPage.rIndexUrl
                )
    }
}

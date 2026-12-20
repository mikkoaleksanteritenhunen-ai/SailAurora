import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: settingsPage

    allowedOrientations: Orientation.All

    property string searchText: ""
    property bool locationSelected: false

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
     * Suomen paikkakuntaluettelo.
     *
     * FMI hakee säätiedon nimen perusteella.
     * Koordinaatit tallennetaan myöhempää käyttöä varten.
     */

    ListModel {
        id: cityModel

        ListElement {
            cityName: "Espoo"
            latitudeValue: 60.2055
            longitudeValue: 24.6559
        }

        ListElement {
            cityName: "Helsinki"
            latitudeValue: 60.1699
            longitudeValue: 24.9384
        }

        ListElement {
            cityName: "Hyvinkää"
            latitudeValue: 60.6330
            longitudeValue: 24.8581
        }

        ListElement {
            cityName: "Hämeenlinna"
            latitudeValue: 60.9959
            longitudeValue: 24.4643
        }

        ListElement {
            cityName: "Iisalmi"
            latitudeValue: 63.5592
            longitudeValue: 27.1907
        }

        ListElement {
            cityName: "Joensuu"
            latitudeValue: 62.6010
            longitudeValue: 29.7636
        }

        ListElement {
            cityName: "Jyväskylä"
            latitudeValue: 62.2426
            longitudeValue: 25.7473
        }

        ListElement {
            cityName: "Jämsä"
            latitudeValue: 61.8642
            longitudeValue: 25.1900
        }

        ListElement {
            cityName: "Kajaani"
            latitudeValue: 64.2273
            longitudeValue: 27.7285
        }

        ListElement {
            cityName: "Kemi"
            latitudeValue: 65.7364
            longitudeValue: 24.5637
        }

        ListElement {
            cityName: "Kokkola"
            latitudeValue: 63.8385
            longitudeValue: 23.1307
        }

        ListElement {
            cityName: "Kotka"
            latitudeValue: 60.4664
            longitudeValue: 26.9458
        }

        ListElement {
            cityName: "Kouvola"
            latitudeValue: 60.8681
            longitudeValue: 26.7042
        }

        ListElement {
            cityName: "Kuopio"
            latitudeValue: 62.8924
            longitudeValue: 27.6770
        }

        ListElement {
            cityName: "Lahti"
            latitudeValue: 60.9827
            longitudeValue: 25.6615
        }

        ListElement {
            cityName: "Lappeenranta"
            latitudeValue: 61.0587
            longitudeValue: 28.1887
        }

        ListElement {
            cityName: "Mikkeli"
            latitudeValue: 61.6878
            longitudeValue: 27.2736
        }

        ListElement {
            cityName: "Oulu"
            latitudeValue: 65.0121
            longitudeValue: 25.4651
        }

        ListElement {
            cityName: "Pori"
            latitudeValue: 61.4851
            longitudeValue: 21.7974
        }

        ListElement {
            cityName: "Porvoo"
            latitudeValue: 60.3932
            longitudeValue: 25.6639
        }

        ListElement {
            cityName: "Rovaniemi"
            latitudeValue: 66.5039
            longitudeValue: 25.7294
        }

        ListElement {
            cityName: "Salo"
            latitudeValue: 60.3833
            longitudeValue: 23.1333
        }

        ListElement {
            cityName: "Savonlinna"
            latitudeValue: 61.8689
            longitudeValue: 28.8790
        }

        ListElement {
            cityName: "Seinäjoki"
            latitudeValue: 62.7903
            longitudeValue: 22.8403
        }

        ListElement {
            cityName: "Tampere"
            latitudeValue: 61.4978
            longitudeValue: 23.7610
        }

        ListElement {
            cityName: "Tornio"
            latitudeValue: 65.8481
            longitudeValue: 24.1466
        }

        ListElement {
            cityName: "Turku"
            latitudeValue: 60.4518
            longitudeValue: 22.2666
        }

        ListElement {
            cityName: "Vaasa"
            latitudeValue: 63.0951
            longitudeValue: 21.6165
        }

        ListElement {
            cityName: "Vantaa"
            latitudeValue: 60.2934
            longitudeValue: 25.0378
        }
    }

    /*
     * Suodatettu hakutulos.
     */

    ListModel {
        id: suggestionModel
    }

    function validNumber(value) {
        return value !== null
                && value !== undefined
                && value !== ""
                && !isNaN(Number(value))
                && isFinite(Number(value))
    }

    function formattedTemperature() {
        if (!validNumber(
                    fmiService.temperature)) {
            return "–"
        }

        return Number(
                    fmiService.temperature
                ).toFixed(1) + " °C"
    }

    function formattedCloudCover() {
        if (!validNumber(
                    fmiService.cloudCover)) {
            return "–"
        }

        return Math.round(
                    Number(
                        fmiService.cloudCover
                    )
                ) + " %"
    }

    function formattedWindSpeed() {
        if (!validNumber(
                    fmiService.windSpeed)) {
            return "–"
        }

        return Number(
                    fmiService.windSpeed
                ).toFixed(1) + " m/s"
    }

    function formattedPrecipitation() {
        if (!validNumber(
                    fmiService.precipitation)) {
            return "–"
        }

        return Number(
                    fmiService.precipitation
                ).toFixed(1) + " mm"
    }

    function updateSuggestions(text) {
        suggestionModel.clear()

        var query =
                String(text || "")
                .trim()
                .toLowerCase()

        if (query.length < 1) {
            return
        }

        var index
        var resultCount = 0

        for (index = 0;
             index < cityModel.count;
             index++) {
            var city = cityModel.get(index)

            var normalizedCityName =
                    String(city.cityName)
                    .toLowerCase()

            if (normalizedCityName
                    .indexOf(query) === 0) {
                suggestionModel.append({
                    "cityName":
                        city.cityName,

                    "latitudeValue":
                        city.latitudeValue,

                    "longitudeValue":
                        city.longitudeValue
                })

                resultCount++

                if (resultCount >= 6) {
                    break
                }
            }
        }
    }

    function selectCity(
            cityName,
            latitude,
            longitude) {
        placeField.text = cityName
        placeField.focus = false

        locationSelected = true
        suggestionModel.clear()

        AppSettings.saveLocation(
                    cityName,
                    latitude,
                    longitude
                )

        fmiService.refreshForPlace(
                    cityName
                )
    }

    function saveTypedPlace() {
        var cityName =
                String(placeField.text)
                .trim()

        if (cityName.length === 0) {
            placeField.errorHighlight = true
            return
        }

        placeField.errorHighlight = false
        locationSelected = true
        suggestionModel.clear()

        /*
         * Jos kirjoitettu nimi vastaa luettelon kaupunkia,
         * tallennetaan myös koordinaatit.
         */

        var index

        for (index = 0;
             index < cityModel.count;
             index++) {
            var city = cityModel.get(index)

            if (String(city.cityName).toLowerCase()
                    === cityName.toLowerCase()) {
                selectCity(
                            city.cityName,
                            city.latitudeValue,
                            city.longitudeValue
                        )
                return
            }
        }

        /*
         * Tuntematon nimi tallennetaan ilman
         * koordinaattien muuttamista.
         *
         * FMI kertoo haun avulla, löytyykö paikka.
         */

        AppSettings.saveLocation(
                    cityName,
                    AppSettings.latitude,
                    AppSettings.longitude
                )

        fmiService.refreshForPlace(cityName)
    }

    function restoreDefaults() {
        AppSettings.restoreDefaults()

        placeField.text =
                AppSettings.placeName

        automaticUpdateSwitch.checked =
                AppSettings.autoUpdate

        locationSelected = true
        suggestionModel.clear()

        fmiService.refreshForPlace(
                    AppSettings.placeName
                )
    }

    Rectangle {
        anchors.fill: parent
        color: settingsPage.nightBlueColor

        Rectangle {
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
            }

            height: Theme.paddingSmall
            color: settingsPage.auroraBlueColor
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
                text: qsTr(
                          "Palauta oletusasetukset"
                      )

                onClicked: {
                    settingsPage.restoreDefaults()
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
                title: qsTr("Asetukset")
                description: qsTr("Sijainti ja päivitykset")
            }

            SectionHeader {
                text: qsTr("Sääpaikkakunta")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    locationColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: settingsPage.cardBlueColor

                border.width: 1

                border.color:
                    fmiService.hasError
                    ? settingsPage.errorColor
                    : settingsPage.auroraBlueColor

                Column {
                    id: locationColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Hae paikkakunta"
                              )

                        color:
                            settingsPage.auroraGreenColor

                        font.pixelSize:
                            Theme.fontSizeLarge

                        font.bold: true
                    }

                    Label {
                        width: parent.width

                        text: qsTr(
                                  "Aloita kaupungin nimen "
                                  + "kirjoittaminen ja valitse "
                                  + "sopiva vaihtoehto."
                              )

                        color:
                            settingsPage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        wrapMode: Text.Wrap
                    }

                    TextField {
                        id: placeField

                        width: parent.width

                        label: qsTr("Paikkakunta")

                        placeholderText:
                            qsTr(
                                "Esimerkiksi Jyväskylä"
                              )

                        EnterKey.iconSource:
                            "image://theme/"
                            + "icon-m-enter-accept"

                        onTextChanged: {
                            if (!locationSelected) {
                                settingsPage.updateSuggestions(
                                            text
                                        )
                            }

                            locationSelected = false
                        }

                        EnterKey.onClicked: {
                            focus = false
                            settingsPage.saveTypedPlace()
                        }
                    }

                    /*
                     * Hakuehdotukset.
                     */

                    Column {
                        width: parent.width
                        spacing: Theme.paddingSmall

                        visible:
                            suggestionModel.count > 0
                            && placeField.focus

                        Repeater {
                            model: suggestionModel

                            BackgroundItem {
                                width: locationColumn.width
                                height: Theme.itemSizeMedium

                                onClicked: {
                                    settingsPage.selectCity(
                                                cityName,
                                                latitudeValue,
                                                longitudeValue
                                            )
                                }

                                Row {
                                    x: Theme.paddingMedium

                                    anchors.verticalCenter:
                                        parent.verticalCenter

                                    width:
                                        parent.width
                                        - 2 * Theme.paddingMedium

                                    spacing: Theme.paddingMedium

                                    Label {
                                        width:
                                            parent.width
                                            - coordinatesLabel.width
                                            - parent.spacing

                                        text: cityName

                                        color:
                                            settingsPage
                                            .primaryTextColor

                                        font.bold: true

                                        elide: Text.ElideRight
                                    }

                                    Label {
                                        id: coordinatesLabel

                                        text:
                                            Number(
                                                latitudeValue
                                            ).toFixed(2)
                                            + ", "
                                            + Number(
                                                longitudeValue
                                            ).toFixed(2)

                                        color:
                                            settingsPage
                                            .secondaryTextColor

                                        font.pixelSize:
                                            Theme.fontSizeExtraSmall
                                    }
                                }
                            }
                        }
                    }

                    Button {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        text:
                            fmiService.loading
                            ? qsTr("Haetaan säätä...")
                            : qsTr(
                                "Tallenna ja hae sää"
                              )

                        enabled:
                            !fmiService.loading
                            && placeField
                               .text.trim().length > 0

                        onClicked: {
                            settingsPage.saveTypedPlace()
                        }
                    }

                    BusyIndicator {
                        anchors.horizontalCenter:
                            parent.horizontalCenter

                        running: fmiService.loading
                        size: BusyIndicatorSize.Medium
                    }

                    Label {
                        width: parent.width

                        text:
                            qsTr("Tallennettu sijainti")
                            + ": "
                            + AppSettings.placeName

                        color:
                            settingsPage.primaryTextColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        text:
                            Number(
                                AppSettings.latitude
                            ).toFixed(4)
                            + ", "
                            + Number(
                                AppSettings.longitude
                            ).toFixed(4)

                        color:
                            settingsPage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeExtraSmall

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }

                    Label {
                        width: parent.width

                        visible: fmiService.hasError

                        text: fmiService.errorText

                        color: settingsPage.errorColor

                        font.pixelSize:
                            Theme.fontSizeSmall

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }
                }
            }

            /*
             * Säähaun tulos
             */

            SectionHeader {
                text: qsTr("Säähaun tulos")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    weatherColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: settingsPage.cardBlueColor

                border.width: 1

                border.color:
                    fmiService.hasData
                    ? settingsPage.auroraGreenColor
                    : settingsPage.borderColor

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
                            fmiService.hasData
                            ? fmiService.placeName
                            : qsTr(
                                "Ei vielä säätietoja"
                              )

                        color:
                            fmiService.hasData
                            ? settingsPage.auroraGreenColor
                            : settingsPage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeLarge

                        font.bold: true

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }

                    Row {
                        width: parent.width
                        spacing: Theme.paddingMedium

                        Rectangle {
                            width:
                                (parent.width
                                 - parent.spacing) / 2

                            height: Theme.itemSizeHuge

                            radius: Theme.paddingMedium
                            color:
                                settingsPage
                                .cardHighlightColor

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
                                        settingsPage
                                        .secondaryTextColor

                                    font.pixelSize:
                                        Theme.fontSizeExtraSmall

                                    horizontalAlignment:
                                        Text.AlignHCenter
                                }

                                Label {
                                    width: parent.width

                                    text:
                                        settingsPage
                                        .formattedTemperature()

                                    color:
                                        settingsPage
                                        .auroraBlueColor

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

                            radius: Theme.paddingMedium
                            color:
                                settingsPage
                                .cardHighlightColor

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
                                        settingsPage
                                        .secondaryTextColor

                                    font.pixelSize:
                                        Theme.fontSizeExtraSmall

                                    horizontalAlignment:
                                        Text.AlignHCenter
                                }

                                Label {
                                    width: parent.width

                                    text:
                                        settingsPage
                                        .formattedCloudCover()

                                    color:
                                        settingsPage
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

                    Row {
                        width: parent.width
                        spacing: Theme.paddingMedium

                        Rectangle {
                            width:
                                (parent.width
                                 - parent.spacing) / 2

                            height: Theme.itemSizeHuge

                            radius: Theme.paddingMedium
                            color:
                                settingsPage
                                .cardHighlightColor

                            Column {
                                anchors.centerIn: parent

                                width:
                                    parent.width
                                    - 2 * Theme.paddingMedium

                                spacing: Theme.paddingSmall

                                Label {
                                    width: parent.width

                                    text: qsTr("Tuuli")

                                    color:
                                        settingsPage
                                        .secondaryTextColor

                                    font.pixelSize:
                                        Theme.fontSizeExtraSmall

                                    horizontalAlignment:
                                        Text.AlignHCenter
                                }

                                Label {
                                    width: parent.width

                                    text:
                                        settingsPage
                                        .formattedWindSpeed()

                                    color:
                                        settingsPage
                                        .auroraGreenColor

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

                            radius: Theme.paddingMedium
                            color:
                                settingsPage
                                .cardHighlightColor

                            Column {
                                anchors.centerIn: parent

                                width:
                                    parent.width
                                    - 2 * Theme.paddingMedium

                                spacing: Theme.paddingSmall

                                Label {
                                    width: parent.width

                                    text: qsTr("Sade 1 h")

                                    color:
                                        settingsPage
                                        .secondaryTextColor

                                    font.pixelSize:
                                        Theme.fontSizeExtraSmall

                                    horizontalAlignment:
                                        Text.AlignHCenter
                                }

                                Label {
                                    width: parent.width

                                    text:
                                        settingsPage
                                        .formattedPrecipitation()

                                    color:
                                        settingsPage
                                        .auroraBlueColor

                                    font.pixelSize:
                                        Theme.fontSizeLarge

                                    font.bold: true

                                    horizontalAlignment:
                                        Text.AlignHCenter
                                }
                            }
                        }
                    }

                    Label {
                        width: parent.width

                        text:
                            qsTr("Päivitetty")
                            + ": "
                            + (
                                fmiService
                                .updatedText.length > 0
                                ? fmiService.updatedText
                                : qsTr(
                                    "Ei vielä päivitetty"
                                  )
                              )

                        color:
                            settingsPage.secondaryTextColor

                        font.pixelSize:
                            Theme.fontSizeExtraSmall

                        horizontalAlignment:
                            Text.AlignHCenter

                        wrapMode: Text.Wrap
                    }
                }
            }

            /*
             * Päivitysasetukset
             */

            SectionHeader {
                text: qsTr("Päivitykset")
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x

                height:
                    updateColumn.height
                    + 2 * Theme.paddingLarge

                radius: Theme.paddingLarge
                color: settingsPage.cardBlueColor

                border.width: 1
                border.color: settingsPage.borderColor

                Column {
                    id: updateColumn

                    x: Theme.paddingLarge
                    y: Theme.paddingLarge

                    width:
                        parent.width
                        - 2 * Theme.paddingLarge

                    spacing: Theme.paddingMedium

                    TextSwitch {
                        id: automaticUpdateSwitch

                        width: parent.width

                        text:
                            qsTr(
                                "Päivitä automaattisesti"
                              )

                        description:
                            qsTr(
                                "Päivitä RWC-, NOAA- ja "
                                + "FMI-tiedot sovelluksen "
                                + "käynnistyessä."
                              )

                        checked:
                            AppSettings.autoUpdate

                        onCheckedChanged: {
                            AppSettings.saveAutoUpdate(
                                        checked
                                    )
                        }
                    }
                }
            }

            Button {
                anchors.horizontalCenter:
                    parent.horizontalCenter

                text:
                    qsTr("Palauta oletusasetukset")

                onClicked: {
                    settingsPage.restoreDefaults()
                }
            }

            Item {
                width: 1
                height: Theme.paddingLarge
            }
        }
    }

    Component.onCompleted: {
        placeField.text =
                AppSettings.placeName

        automaticUpdateSwitch.checked =
                AppSettings.autoUpdate

        suggestionModel.clear()
        locationSelected = true

        /*
         * Varmistetaan, että C++-sääpalvelu käyttää
         * tallennettua kaupunkia.
         */

        if (fmiService.placeName
                !== AppSettings.placeName) {
            fmiService.placeName =
                    AppSettings.placeName
        }
    }
}

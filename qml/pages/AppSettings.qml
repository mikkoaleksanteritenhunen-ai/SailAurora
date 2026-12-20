pragma Singleton

import QtQuick 2.6

QtObject {
    id: appSettings

    /*
     * Paikkakunnan pysyvä tallennus tapahtuu
     * FmiService-palvelussa C++ QSettingsillä.
     *
     * Tämä singleton välittää asetukset muille
     * QML-sivuille ilman Qt.labs.settings-moduulia.
     */

    property bool autoUpdate: true

    property double latitude: 62.2426
    property double longitude: 25.7473

    readonly property string placeName:
        fmiService
        && fmiService.placeName
        && fmiService.placeName.length > 0
        ? fmiService.placeName
        : "Jyväskylä"

    readonly property string selectedLocation:
        placeName

    readonly property double selectedLatitude:
        latitude

    readonly property double selectedLongitude:
        longitude

    function saveLocation(
            name,
            locationLatitude,
            locationLongitude) {
        var normalizedName =
                String(name || "").trim()

        if (normalizedName.length === 0) {
            return false
        }

        if (locationLatitude !== undefined
                && locationLatitude !== null
                && !isNaN(
                    Number(locationLatitude)
                )) {
            latitude =
                    Number(locationLatitude)
        }

        if (locationLongitude !== undefined
                && locationLongitude !== null
                && !isNaN(
                    Number(locationLongitude)
                )) {
            longitude =
                    Number(locationLongitude)
        }

        /*
         * FmiService::setPlaceName() tallentaa nimen
         * pysyvästi C++ QSettings-järjestelmään.
         */

        fmiService.placeName =
                normalizedName

        console.log(
                    "Sijainti asetettu:",
                    normalizedName,
                    latitude,
                    longitude
                )

        return true
    }

    function saveAutoUpdate(enabled) {
        autoUpdate = Boolean(enabled)

        console.log(
                    "Automaattinen päivitys:",
                    autoUpdate
                )
    }

    function restoreDefaults() {
        latitude = 62.2426
        longitude = 25.7473
        autoUpdate = true

        fmiService.placeName =
                "Jyväskylä"

        console.log(
                    "Oletusasetukset palautettu"
                )
    }
}

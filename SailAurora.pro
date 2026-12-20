TEMPLATE = app

TARGET = harbour-sailaurora
VERSION = 0.2.0

#
# Qt-moduulit
#

QT += \
    core \
    gui \
    qml \
    quick \
    network

#
# Käännösasetukset
#

CONFIG += \
    c++11 \
    sailfishapp \
    sailfishapp_i18n

PKGCONFIG += \
    sailfishapp

#
# C++-lähdetiedostot
#

SOURCES += \
    src/main.cpp \
    src/services/fmiservice.cpp \
    src/services/noaaservice.cpp

#
# C++-otsikkotiedostot
#

HEADERS += \
    src/services/fmiservice.h \
    src/services/noaaservice.h

#
# Sovelluskuvakkeiden koot
#

SAILFISHAPP_ICONS = \
    86x86 \
    108x108 \
    128x128 \
    172x172

#
# Käännöstiedostot
#

TRANSLATIONS += \
    translations/harbour-sailaurora-en.ts \
    translations/harbour-sailaurora-sv.ts \
    translations/harbour-sailaurora-de.ts \
    translations/harbour-sailaurora-et.ts \
    translations/harbour-sailaurora-nb.ts \
    translations/harbour-sailaurora-da.ts \
    translations/harbour-sailaurora-fr.ts

#
# Pakettitiedostot
#

OTHER_FILES += \
    rpm/harbour-sailaurora.spec \
    desktop/harbour-sailaurora.desktop

#
# Sovelluksen pää-QML ja Cover
#

OTHER_FILES += \
    qml/harbour-sailaurora.qml \
    qml/cover/CoverPage.qml

#
# QML-palvelut
#

OTHER_FILES += \
    qml/services/RwcService.qml

#
# QML-sivut
#

OTHER_FILES += \
    qml/pages/qmldir \
    qml/pages/AboutPage.qml \
    qml/pages/AppSettings.qml \
    qml/pages/AuroraFinlandPage.qml \
    qml/pages/AuroraPage.qml \
    qml/pages/AvaruussaakeskusPage.qml \
    qml/pages/AvaruussaaSuomessaPage.qml \
    qml/pages/HomePage.qml \
    qml/pages/LocationSettings.qml \
    qml/pages/ObservationPage.qml \
    qml/pages/RevontulikameratPage.qml \
    qml/pages/SettingsPage.qml

#
# QML-teema
#

OTHER_FILES += \
    qml/theme/NordicGlass.qml

#
# Desktop-tiedoston asennus
#

desktop_file.files = \
    desktop/harbour-sailaurora.desktop

desktop_file.path = \
    /usr/share/applications

INSTALLS += \
    desktop_file

DISTFILES += \
    qml/pages/RIndexPage.qml

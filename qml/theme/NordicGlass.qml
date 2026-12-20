import QtQuick 2.6
import Sailfish.Silica 1.0

Rectangle {
    id: nordicGlass

    property alias contentItem: contentContainer
    default property alias contentData: contentContainer.data

    property color backgroundColor: "#0E1B2D"
    property color borderColor: "#29445F"
    property color accentColor: "#55E0A3"

    property real backgroundOpacity: 0.94
    property real contentMargin: Theme.paddingLarge
    property real contentSpacing: Theme.paddingMedium

    property bool accentVisible: false

    x: Theme.horizontalPageMargin

    width:
        parent
        ? parent.width - 2 * Theme.horizontalPageMargin
        : 0

    height:
        contentContainer.height
        + 2 * nordicGlass.contentMargin

    radius: Theme.paddingLarge

    color: nordicGlass.backgroundColor
    opacity: nordicGlass.backgroundOpacity

    border.width: 1
    border.color: nordicGlass.borderColor

    Rectangle {
        id: accentLine

        anchors {
            left: parent.left
            top: parent.top
            bottom: parent.bottom
        }

        width: Theme.paddingSmall
        radius: nordicGlass.radius

        visible: nordicGlass.accentVisible
        color: nordicGlass.accentColor
    }

    Column {
        id: contentContainer

        x:
            nordicGlass.contentMargin
            + (nordicGlass.accentVisible
               ? Theme.paddingSmall
               : 0)

        y: nordicGlass.contentMargin

        width:
            parent.width
            - 2 * nordicGlass.contentMargin
            - (nordicGlass.accentVisible
               ? Theme.paddingSmall
               : 0)

        spacing: nordicGlass.contentSpacing
    }
}

import QtQuick
import PianolexiaStyle

// General "Surface" element that also functions as a LightReceiver.

Item {
    id: root

    required property color surfaceColor
    property bool lightOnHoverOnly: false

    property alias radius: background.radius
    property alias border: background.border
    property alias topLeftRadius: background.topLeftRadius
    property alias topRightRadius: background.topRightRadius
    property alias bottomLeftRadius: background.bottomLeftRadius
    property alias bottomRightRadius: background.bottomRightRadius
    property alias gradient: background.gradient

    Rectangle {
        id: background

        anchors.fill: parent
        color: root.surfaceColor
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop {
                color: Qt.alpha(root.surfaceColor, 0.14)
                position: 0
            }
            GradientStop {
                color: Qt.alpha(root.surfaceColor, 0.34)
                position: 1
            }
        }

        Behavior on border.color {
            ColorAnimation {
                duration: 150
            }
        }
    }

    LightReceiver {
        anchors.fill: parent
        opacity: root.enabled && (!root.lightOnHoverOnly || hover.hovered) ? 1 : 0
        source: background

        Behavior on opacity {
            NumberAnimation {
                duration: 300
            }
        }
    }

    HoverHandler {
        id: hover
    }
}

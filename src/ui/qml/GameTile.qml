import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import PianolexiaStyle

Pane {
    id: root

    required property string description
    required property string title

    signal activated

    scale: hover.hovered ? 1.02 : 1.0

    background: Rectangle {
        border.color: hover.hovered ? Theme.accent : Theme.line
        color: Theme.surface
        radius: Theme.radius

        Behavior on border.color {
            ColorAnimation {
                duration: 150
            }
        }
    }
    Behavior on scale {
        NumberAnimation {
            duration: 150
            easing.type: Easing.OutCubic
        }
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: Theme.spacingS

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 64
            color: Theme.background
            radius: Theme.radius / 2
        }
        Label {
            color: Theme.text
            font: Theme.headingFont
            text: root.title
        }
        Label {
            Layout.fillHeight: true
            Layout.fillWidth: true
            color: Theme.textMuted
            font: Theme.bodyFont
            text: root.description
            wrapMode: Text.WordWrap
        }
    }
    HoverHandler {
        id: hover

        cursorShape: Qt.PointingHandCursor
    }
    TapHandler {
        onTapped: root.activated()
    }
}

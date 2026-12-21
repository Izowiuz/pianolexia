import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects
import PianolexiaStyle

Pane {
    id: root

    required property string description
    required property int index
    readonly property real maxTilt: 9
    required property color tileColor
    readonly property real tiltX: hover.hovered ? (0.5 - hover.point.position.y / height) * 2 * maxTilt : 0
    readonly property real tiltY: hover.hovered ? (hover.point.position.x / width - 0.5) * 2 * maxTilt : 0
    required property string title

    signal activated

    padding: 1
    scale: hover.hovered ? 1.02 : 1.0
    z: card.wasActivated ? 1 : 0

    background: Item {
        id: background

        RectangularShadow {
            anchors.fill: card
            blur: hover.hovered ? 50 : 30
            color: hover.hovered ? Qt.alpha(root.tileColor, 0.28) : Qt.rgba(20 / 255, 30 / 255, 45 / 255, 0.08)
            offset.y: hover.hovered ? 22 : 10
            radius: card.radius

            Behavior on blur {
                NumberAnimation {
                    duration: 300
                }
            }
            Behavior on color {
                ColorAnimation {
                    duration: 300
                }
            }
        }
        Rectangle {
            id: card

            property real progress: wasActivated ? 1 : 0
            readonly property real targetSize: 2 * Math.hypot(Window.width, Window.height)
            property bool wasActivated: false

            anchors.centerIn: parent
            color: Theme.surface
            height: parent.height + (targetSize - parent.height) * progress
            radius: Theme.radius + (width / 2 - Theme.radius) * progress
            width: parent.width + (targetSize - parent.width) * progress

            Behavior on progress {
                NumberAnimation {
                    duration: 350
                    easing.type: Easing.InCubic
                }
            }
        }
    }
    Behavior on scale {
        NumberAnimation {
            duration: 150
            easing.type: Easing.OutCubic
        }
    }
    transform: [
        Rotation {
            angle: root.tiltX
            distanceToPlane: 900

            axis {
                x: 1
                y: 0
                z: 0
            }
            origin {
                x: root.width / 2
                y: root.height / 2
            }
        },
        Rotation {
            angle: root.tiltY
            distanceToPlane: 900

            axis {
                x: 0
                y: 1
                z: 0
            }
            origin {
                x: root.width / 2
                y: root.height / 2
            }
        }
    ]

    ColumnLayout {
        anchors.fill: parent
        opacity: 1 - card.progress
        spacing: Theme.spacingS

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 150
            topLeftRadius: Theme.radius
            topRightRadius: Theme.radius

            gradient: Gradient {
                orientation: Gradient.Horizontal

                GradientStop {
                    color: Qt.alpha(root.tileColor, 0.14)
                    position: 0
                }
                GradientStop {
                    color: Qt.alpha(root.tileColor, 0.34)
                    position: 1
                }
            }

            Item {
                anchors.fill: parent
                clip: true
                opacity: hover.hovered ? 1 : 0

                Behavior on opacity {
                    NumberAnimation {
                        duration: 300
                    }
                }

                RectangularShadow {
                    blur: 120
                    color: "white"
                    height: 120
                    radius: 60
                    width: 120
                    x: hover.point.position.x - width / 2
                    y: hover.point.position.y - height / 2
                }
            }
            Text {
                anchors.centerIn: parent
                color: Qt.tint(root.tileColor, Qt.alpha(Theme.text, 0.18))
                font.family: Theme.musicFontFamily
                font.pixelSize: 72
                text: String.fromCharCode(0xE080 + root.index)

                transform: Translate {
                    x: root.tiltY * 1.5
                    y: -root.tiltX * 1.5

                    Behavior on x {
                        NumberAnimation {
                            duration: 150
                            easing.type: Easing.OutCubic
                        }
                    }
                    Behavior on y {
                        NumberAnimation {
                            duration: 150
                            easing.type: Easing.OutCubic
                        }
                    }
                }
            }
        }
        Label {
            Layout.leftMargin: Theme.paddingM
            Layout.rightMargin: Theme.paddingM
            color: Theme.text
            font: Theme.headingFont
            text: root.title
        }
        Label {
            Layout.fillHeight: true
            Layout.fillWidth: true
            Layout.leftMargin: Theme.paddingM
            Layout.rightMargin: Theme.paddingM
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
        onTapped: {
            card.wasActivated = !card.wasActivated;
            root.activated();
        }
    }
}

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects
import PianolexiaStyle

// GameTile component. Used on StartScreen to describe a single game.

Pane {
    id: root

    required property string description
    required property int index
    readonly property real maxTilt: 9
    required property color tileColor
    readonly property real tiltX: hover.hovered ? (0.5 - hover.point.position.y / height) * 2 * maxTilt : 0
    readonly property real tiltY: hover.hovered ? (hover.point.position.x / width - 0.5) * 2 * maxTilt : 0
    required property string title
    required property url icon
    readonly property bool covering: card.progress > 0

    signal activated

    padding: 1
    scale: hover.hovered ? 1.02 : 1.0
    z: covering ? 1 : 0

    background: Item {
        id: background

        RectangularShadow {
            anchors.fill: card
            blur: hover.hovered ? 50 : 30
            color: hover.hovered ? Qt.alpha(root.tileColor, 0.28) : Theme.dark ? Qt.rgba(0, 0, 0, 0.35) : Qt.rgba(20 / 255, 30 / 255, 45 / 255, 0.08)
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

    ColumnLayout {
        anchors.fill: parent
        opacity: 1 - card.progress
        spacing: Theme.spacingS

        Surface {
            id: header

            Layout.fillWidth: true
            Layout.preferredHeight: 150
            topLeftRadius: Theme.radius
            topRightRadius: Theme.radius
            lightColor: "#ffffff"
            lightOnBorderOnly: false
            surfaceColor: root.tileColor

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

                    Behavior on angle {
                        NumberAnimation {
                            duration: 150
                            easing.type: Easing.OutCubic
                        }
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

                    Behavior on angle {
                        NumberAnimation {
                            duration: 150
                            easing.type: Easing.OutCubic
                        }
                    }
                }
            ]

            Image {
                id: gameIcon

                anchors.centerIn: parent
                fillMode: Image.PreserveAspectFit
                source: root.icon
                sourceSize.width: width * 0.7
                sourceSize.height: height * 0.7
                visible: false
            }

            MultiEffect {
                source: gameIcon
                anchors.fill: gameIcon
                colorization: 1.0
                colorizationColor: Qt.tint(root.tileColor, Qt.alpha(Theme.text, 0.18))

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

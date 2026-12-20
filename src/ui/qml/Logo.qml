import QtQuick
import PianolexiaStyle

Row {
    id: root

    property string text: "Pianolexia"
    property real trembleAngle: 7.0
    property int trembleMs: 2000
    property real trembleShift: 4.5

    Repeater {
        model: root.text.length

        Text {
            id: letter

            required property int index

            font: Theme.titleFont
            text: root.text[index]

            transform: [
                Translate {
                    id: shift

                    Behavior on x {
                        NumberAnimation {
                            duration: root.trembleMs
                            easing.type: Easing.InOutSine
                        }
                    }
                    Behavior on y {
                        NumberAnimation {
                            duration: root.trembleMs
                            easing.type: Easing.InOutSine
                        }
                    }
                },
                Rotation {
                    id: tilt

                    origin.x: letter.width / 2
                    origin.y: letter.height / 2

                    Behavior on angle {
                        NumberAnimation {
                            duration: root.trembleMs
                            easing.type: Easing.InOutSine
                        }
                    }
                }
            ]

            HoverHandler {
                id: hover
            }
            Timer {
                interval: root.trembleMs
                repeat: true
                running: hover.hovered

                onRunningChanged: if (!running) {
                    shift.x = 0;
                    shift.y = 0;
                    tilt.angle = 0;
                }
                onTriggered: {
                    shift.x = (Math.random() - 0.5) * 2 * root.trembleShift;
                    shift.y = (Math.random() - 0.5) * 2 * root.trembleShift;
                    tilt.angle = (Math.random() - 0.5) * 2 * root.trembleAngle;
                }
            }
        }
    }
}

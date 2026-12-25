import QtQuick
import PianolexiaStyle

// Pianolexia logo. Letters tremble and catch the light.

Item {
    id: root

    property string text: "Pianolexia"
    property real trembleAngle: 3.0
    property int trembleMs: 3000
    property real trembleShift: 2.0

    implicitHeight: letters.implicitHeight
    implicitWidth: letters.implicitWidth

    Row {
        id: letters

        Repeater {
            model: root.text.length

            Text {
                id: letter

                required property int index
                readonly property int period: root.trembleMs * (0.8 + Math.random() * 0.4)

                color: Theme.text
                font: Theme.titleFont
                opacity: 0.87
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

                Timer {
                    interval: letter.period
                    repeat: true
                    running: true
                    triggeredOnStart: true

                    onTriggered: {
                        shift.x = (Math.random() - 0.5) * 2 * root.trembleShift;
                        shift.y = (Math.random() - 0.5) * 2 * root.trembleShift;
                        tilt.angle = (Math.random() - 0.5) * 2 * root.trembleAngle;
                    }
                }
            }
        }
    }

    // The letters are the mask, so only the letters near the pointer catch the light.
    LightReceiver {
        anchors.fill: parent
        lightColor: Theme.amberLightColor
        source: letters
    }
}

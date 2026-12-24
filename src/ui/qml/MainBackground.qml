import QtQuick
import QtQuick.Effects
import PianolexiaStyle

// Animated background of the Pianolexia.
// General idea is this: I paint onto the notesCanva (w/o dynamic bindings inside it)
// and ShaderEffectSource consumes it as a static texture.

Item {
    id: root

    readonly property list<string> notes: ["\uE1D2", "\uE1D3", "\uE1D5", "\uE1D7", "\uE1D9", "\uE050", "\uE062", "\uE4E5", "\uE1F1"]

    ListModel {
        id: planes

        ListElement {
            elements: 70
            fontSize: 30
            noteAlpha: 0.05
            blur: 1
            duration: 90000
            parallax: 0.01
            intensity: 0.35
        }

        ListElement {
            elements: 30
            fontSize: 46
            noteAlpha: 0.07
            blur: 0.45
            duration: 60000
            parallax: 0.025
            intensity: 0.6
        }

        ListElement {
            elements: 12
            fontSize: 70
            noteAlpha: 0.09
            blur: 0
            duration: 40000
            parallax: 0.05
            intensity: 0.9
        }
    }

    component Plane: Item {
        id: root

        required property int elements
        required property int fontSize
        required property real noteAlpha
        required property real blur
        required property int duration
        required property real parallax
        required property real intensity
        readonly property int swayMs: duration / 10
        readonly property real swayShift: parallax * 400
        readonly property real swayAngle: parallax * 20

        Item {
            id: notesCanva

            width: Screen.width
            height: Screen.height
            visible: false

            Repeater {
                id: notesRepeater

                model: elements

                Text {
                    color: Qt.alpha(Theme.text, noteAlpha)
                    font.family: Theme.musicFontFamily
                    font.pixelSize: fontSize

                    text: notes[Math.floor((Math.random() * notes.length))]

                    Component.onCompleted: {
                        x = Math.random() * (notesCanva.width - width);
                        y = Math.random() * (notesCanva.height - height);
                    }
                }
            }
        }

        MultiEffect {
            id: plate

            anchors.centerIn: parent
            width: notesCanva.width
            height: notesCanva.height
            source: notesCanva
            blurEnabled: root.blur > 0
            blur: root.blur

            transform: [
                Translate {
                    id: shift

                    Behavior on x {
                        NumberAnimation {
                            duration: root.swayMs
                            easing.type: Easing.InOutSine
                        }
                    }
                    Behavior on y {
                        NumberAnimation {
                            duration: root.swayMs
                            easing.type: Easing.InOutSine
                        }
                    }
                },
                Rotation {
                    id: tilt

                    origin.x: plate.width / 2
                    origin.y: plate.height / 2

                    Behavior on angle {
                        NumberAnimation {
                            duration: root.swayMs
                            easing.type: Easing.InOutSine
                        }
                    }
                }
            ]

            LightReceiver {
                anchors.fill: parent
                source: notesCanva
                maskThreshold: root.noteAlpha
                lightColor: Theme.amberLightColor
                intensity: intensity
            }

            Timer {
                interval: root.swayMs
                repeat: true
                running: true
                triggeredOnStart: true

                onTriggered: {
                    shift.x = (Math.random() - 0.5) * 2 * root.swayShift;
                    shift.y = (Math.random() - 0.5) * 2 * root.swayShift;
                    tilt.angle = (Math.random() - 0.5) * 2 * root.swayAngle;
                }
            }
        }
    }

    Repeater {
        model: planes

        Plane {
            anchors.fill: parent
        }
    }
}
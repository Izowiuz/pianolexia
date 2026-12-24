import QtQuick
import QtQuick.Templates as T
import PianolexiaStyle

// Pianolexia styled ScrollBar.

T.ScrollBar {
    id: control

    readonly property real thickness: control.hovered || control.pressed ? 10 : 6

    hoverEnabled: control.enabled
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, implicitContentHeight + topPadding + bottomPadding)
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, implicitContentWidth + leftPadding + rightPadding)
    minimumSize: orientation === Qt.Horizontal ? height / width : width / height
    padding: 2
    visible: control.policy !== T.ScrollBar.AlwaysOff

    contentItem: Rectangle {
        color: Theme.borderStrong
        implicitHeight: control.orientation === Qt.Horizontal ? control.thickness : 0
        implicitWidth: control.orientation === Qt.Vertical ? control.thickness : 0
        opacity: 0
        radius: Math.min(width, height) / 2

        Behavior on implicitWidth {
            NumberAnimation {
                duration: Theme.durationM
                easing.type: Easing.OutCubic
            }
        }
        Behavior on implicitHeight {
            NumberAnimation {
                duration: Theme.durationM
                easing.type: Easing.OutCubic
            }
        }

        states: State {
            name: "active"
            when: control.policy === T.ScrollBar.AlwaysOn || (control.active && control.size < 1.0)

            PropertyChanges {
                control.contentItem.opacity: control.pressed ? 0.8 : control.hovered ? 0.6 : 0.4
            }
        }

        transitions: [
            Transition {
                from: "active"

                SequentialAnimation {
                    PauseAnimation {
                        duration: 450
                    }
                    NumberAnimation {
                        duration: Theme.durationL
                        property: "opacity"
                        target: control.contentItem
                        to: 0
                    }
                }
            },
            Transition {
                to: "active"

                NumberAnimation {
                    duration: Theme.durationM
                    property: "opacity"
                    target: control.contentItem
                }
            }
        ]
    }
}

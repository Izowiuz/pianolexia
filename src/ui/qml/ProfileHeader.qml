import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import PianolexiaStyle

// Greeting pill with the active profile and the "new profile" `subpill`.

RowLayout {
    id: root

    property var profileManager: Pianolexia.profileManager
    readonly property string defaultProfile: "default"
    readonly property real pillHeight: 40
    readonly property real pillPadding: 18
    readonly property real creatorWidth: 260

    spacing: Theme.spacingS

    Surface {
        id: greetingPill

        Layout.preferredHeight: root.pillHeight
        Layout.preferredWidth: greeting.implicitWidth + 2 * root.pillPadding
        border.color: profiles.visible || greetingHover.hovered ? Theme.borderStrong : Theme.borderMuted
        gradient: null
        lightOnBorderOnly: true
        radius: height / 2
        surfaceColor: Theme.surface

        Behavior on Layout.preferredWidth {
            NumberAnimation {
                duration: Theme.durationL
                easing.overshoot: 3
                easing.type: Easing.OutBack
            }
        }

        Text {
            id: greeting

            anchors.centerIn: parent
            color: Theme.text
            font: Theme.headingFont
            text: root.profileManager.activeProfile === root.defaultProfile ? qsTr("Hello!") : qsTr("Hello %1!").arg(root.profileManager.activeProfile)
        }

        HoverHandler {
            id: greetingHover

            cursorShape: Qt.PointingHandCursor
        }

        TapHandler {
            onTapped: profiles.visible ? profiles.close() : profiles.open()
        }

        Popup {
            id: profiles

            closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
            height: Math.min(implicitHeight, 400)
            padding: Theme.paddingS
            transformOrigin: Item.TopLeft
            width: Math.max(260, greetingPill.width)
            y: greetingPill.height + Theme.spacingS

            enter: Transition {
                NumberAnimation {
                    duration: Theme.durationL
                    easing.overshoot: 3
                    easing.type: Easing.OutBack
                    from: 0.9
                    property: "scale"
                    to: 1
                }

                NumberAnimation {
                    duration: Theme.durationM
                    easing.type: Easing.OutCubic
                    from: 0
                    property: "opacity"
                    to: 1
                }
            }

            exit: Transition {
                NumberAnimation {
                    duration: Theme.durationM
                    easing.type: Easing.InCubic
                    property: "scale"
                    to: 0.95
                }

                NumberAnimation {
                    duration: Theme.durationM
                    easing.type: Easing.InCubic
                    property: "opacity"
                    to: 0
                }
            }

            background: Surface {
                border.color: Theme.borderMuted
                gradient: null
                radius: Theme.radius
                surfaceColor: Theme.surface
            }

            contentItem: ListView {
                clip: true
                implicitHeight: contentHeight
                model: root.profileManager.profilesModel
                spacing: 2

                delegate: ItemDelegate {
                    id: entry

                    required property string name

                    highlighted: entry.name === root.profileManager.activeProfile
                    text: entry.name
                    width: ListView.view.width

                    onReleased: {
                        root.profileManager.activeProfile = entry.name;
                        profiles.close();
                    }
                }
            }
        }
    }

    Surface {
        id: pill

        Layout.preferredHeight: root.pillHeight
        Layout.preferredWidth: creator.visible ? root.creatorWidth : root.pillHeight
        border.color: creator.visible || pillHover.hovered ? Theme.borderStrong : Theme.borderMuted
        gradient: null
        lightOnBorderOnly: true
        radius: height / 2
        surfaceColor: Theme.surface

        Behavior on Layout.preferredWidth {
            id: widthBehavior

            NumberAnimation {
                duration: Theme.durationL
                easing.overshoot: 3
                easing.type: widthBehavior.targetValue > root.pillHeight ? Easing.OutBack : Easing.OutCubic
            }
        }

        Text {
            anchors.centerIn: parent
            color: pillHover.hovered ? Theme.text : Theme.textMuted
            font.pixelSize: root.pillHeight * 0.5
            opacity: creator.visible ? 0 : 1
            text: "+"

            Behavior on opacity {
                NumberAnimation {
                    duration: Theme.durationM
                }
            }
        }

        Popup {
            id: creator

            background: null
            closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
            focus: true
            height: pill.height
            leftPadding: root.pillPadding
            modal: false
            rightPadding: root.pillPadding
            width: pill.width
            bottomPadding: 0
            topPadding: 0

            onOpened: nameField.clear()

            contentItem: TextField {
                id: nameField

                ContextMenu.menu: null
                bottomPadding: 0
                topPadding: 0
                background: null
                color: Theme.text
                focus: true
                font: Theme.bodyFont
                verticalAlignment: TextInput.AlignVCenter
                placeholderText: qsTr("Type a profile name")

                onAccepted: {
                    root.profileManager.createProfile(nameField.text);
                    creator.close();
                }
            }
        }

        HoverHandler {
            id: pillHover

            cursorShape: creator.visible ? Qt.IBeamCursor : Qt.PointingHandCursor
        }

        TapHandler {
            enabled: !creator.visible
            onTapped: creator.open()
        }
    }
}

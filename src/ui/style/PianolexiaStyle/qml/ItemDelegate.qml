import QtQuick
import QtQuick.Templates as T
import PianolexiaStyle

// Pianolexia styled ItemDelegate. A row in a list or in a ComboBox popup.

T.ItemDelegate {
    id: control

    bottomPadding: 7
    hoverEnabled: control.enabled
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, implicitContentHeight + topPadding + bottomPadding)
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, implicitContentWidth + leftPadding + rightPadding)
    leftPadding: 11
    rightPadding: 11
    topPadding: 7
    opacity: enabled ? 1 : Theme.disabledOpacity

    Behavior on opacity {
        NumberAnimation {
            duration: Theme.durationM
        }
    }

    background: Rectangle {
        color: control.down ? Theme.borderMuted : control.highlighted || control.hovered ? Theme.background : Qt.alpha(Theme.background, 0)
        radius: Theme.radius - Theme.paddingS / 2

        Behavior on color {
            ColorAnimation {
                duration: Theme.durationM
            }
        }
    }

    contentItem: Text {
        color: Theme.text
        elide: Text.ElideRight
        font: control.font
        text: control.text
        verticalAlignment: Text.AlignVCenter
    }

    scale: control.pressed ? 0.95 : 1

    Behavior on scale {
        id: press

        NumberAnimation {
            duration: press.targetValue < 1 ? Theme.durationL : Theme.durationM
            easing.type: press.targetValue < 1 ? Easing.OutCubic : Easing.OutBack
            easing.overshoot: 3
        }
    }
}

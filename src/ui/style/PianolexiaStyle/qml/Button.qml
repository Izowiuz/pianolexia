import QtQuick
import QtQuick.Templates as T
import PianolexiaStyle

// Pianolexia styled Button.

T.Button {
    id: control

    readonly property real maxTiltX: 20
    readonly property real maxTiltY: 15

    bottomPadding: 7
    font.weight: Font.Medium
    hoverEnabled: control.enabled
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, implicitContentHeight + topPadding + bottomPadding)
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, implicitContentWidth + leftPadding + rightPadding)
    leftPadding: 15
    rightPadding: 15
    topPadding: 7
    opacity: enabled ? 1 : Theme.disabledOpacity

    Behavior on opacity {
        NumberAnimation {
            duration: Theme.durationM
        }
    }

    background: Surface {
        border.color: control.checked ? Theme.accent : Theme.borderMuted
        lightColor: Theme.amberLightColor
        lightOnBorderOnly: true
        surfaceColor: control.checked ? Theme.accent : Theme.surface
        radius: height / 2
        gradient: null
    }

    contentItem: Text {
        color: control.checked ? Theme.textOnAccent : Theme.text
        font: control.font
        horizontalAlignment: Text.AlignHCenter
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

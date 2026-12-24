import QtQuick
import QtQuick.Templates as T
import PianolexiaStyle

// Pianolexia styled ToolTip.

T.ToolTip {
    id: control

    bottomPadding: 7
    closePolicy: T.Popup.CloseOnEscape | T.Popup.CloseOnPressOutsideParent | T.Popup.CloseOnReleaseOutsideParent
    font.weight: Font.Medium
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, implicitContentHeight + topPadding + bottomPadding)
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, implicitContentWidth + leftPadding + rightPadding)
    leftPadding: 15
    margins: Theme.spacingS
    rightPadding: 15
    topPadding: 7
    transformOrigin: Item.Bottom
    x: parent ? (parent.width - implicitWidth) / 2 : 0
    y: -implicitHeight - Theme.spacingS

    background: Surface {
        border.color: Theme.borderMuted
        gradient: null
        radius: height / 2
        surfaceColor: Theme.surface
    }

    contentItem: Text {
        color: Theme.text
        font: control.font
        horizontalAlignment: Text.AlignHCenter
        text: control.text
        verticalAlignment: Text.AlignVCenter
    }

    enter: Transition {
        NumberAnimation {
            duration: Theme.durationL
            easing.overshoot: 6
            easing.type: Easing.OutBack
            from: 0.9
            property: "scale"
            to: 1
        }
        NumberAnimation {
            duration: Theme.durationM
            from: 0
            property: "opacity"
            to: 1
        }
    }

    exit: Transition {
        NumberAnimation {
            duration: Theme.durationM
            from: 1
            property: "opacity"
            to: 0
        }
    }
}

import QtQuick
import QtQuick.Templates as T
import PianolexiaStyle

// Pianolexia styled Button.

T.Button {
    id: control

    bottomPadding: 7
    font.weight: Font.Medium
    hoverEnabled: true
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, implicitContentHeight + topPadding + bottomPadding)
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, implicitContentWidth + leftPadding + rightPadding)
    leftPadding: 15
    rightPadding: 15
    topPadding: 7

    background: Surface {
        border.color: control.checked ? Theme.accent : control.hovered ? Theme.textMuted : Theme.border
        surfaceColor: control.checked ? Theme.accent : Theme.surface
        radius: height / 2

        Behavior on border.color {
            ColorAnimation {
                duration: 150
            }
        }
    }
    contentItem: Text {
        color: control.checked ? Theme.surface : Theme.text
        font: control.font
        horizontalAlignment: Text.AlignHCenter
        text: control.text
        verticalAlignment: Text.AlignVCenter
    }
}

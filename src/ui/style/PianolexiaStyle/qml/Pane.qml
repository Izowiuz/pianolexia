import QtQuick
import QtQuick.Templates as T

// Pianolexia styled Pane.

T.Pane {
    id: control

    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, contentHeight + topPadding + bottomPadding)
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, contentWidth + leftPadding + rightPadding)
    padding: Theme.paddingM

    background: Surface {
        border.color: Theme.borderMuted
        surfaceColor: Theme.surfaceMuted
        radius: Theme.radius
        gradient: null

        Behavior on surfaceColor {
            ColorAnimation {
                duration: Theme.durationM
            }
        }
    }
}

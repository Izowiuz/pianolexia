import QtQuick
import QtQuick.Templates as T

// Pianolexia styled Pane.

T.Pane {
    id: control

    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, contentHeight + topPadding + bottomPadding)
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, contentWidth + leftPadding + rightPadding)
    padding: Theme.paddingM

    background: Rectangle {
        border.color: Theme.border
        color: Theme.surface
        radius: Theme.radius
    }
}

import QtQuick
import QtQuick.Templates as T
import PianolexiaStyle

// Pianolexia styled Slider. Horizontal only.

T.Slider {
    id: control

    property int decimals: 0

    hoverEnabled: control.enabled
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, implicitHandleHeight + topPadding + bottomPadding)
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, implicitHandleWidth + leftPadding + rightPadding)
    opacity: enabled ? 1 : Theme.disabledOpacity
    padding: 0
    snapMode: T.Slider.SnapAlways

    Behavior on opacity {
        NumberAnimation {
            duration: Theme.durationM
        }
    }

    ToolTip {
        parent: control.handle
        visible: control.pressed
        text: control.value.toLocaleString(Qt.locale(), 'f', control.decimals)
    }

    background: Rectangle {
        id: track

        border.color: Theme.borderMuted
        color: Theme.background
        height: implicitHeight
        implicitHeight: 10
        implicitWidth: 200
        radius: height / 2
        width: control.availableWidth
        x: control.leftPadding
        y: control.topPadding + (control.availableHeight - height) / 2

        Rectangle {
            readonly property real handleCenter: control.handle.x - control.leftPadding + control.handle.width / 2

            color: Theme.border
            height: parent.height
            radius: parent.radius
            width: control.mirrored ? parent.width - handleCenter : handleCenter
            x: control.mirrored ? handleCenter : 0
        }
    }

    handle: Surface {
        border.color: control.hovered || control.pressed ? Theme.borderStrong : Theme.borderMuted
        gradient: null
        implicitHeight: 24
        implicitWidth: 24
        radius: width / 2
        surfaceColor: Theme.surface
        x: control.leftPadding + control.visualPosition * (control.availableWidth - width)
        y: control.topPadding + (control.availableHeight - height) / 2
    }
}

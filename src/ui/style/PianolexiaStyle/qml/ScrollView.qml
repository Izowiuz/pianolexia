import QtQuick
import QtQuick.Templates as T

T.ScrollView {
    id: control

    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, implicitContentHeight + topPadding + bottomPadding)
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, implicitContentWidth + leftPadding + rightPadding)

    ScrollBar.vertical: ScrollBar {
        parent: control

        anchors.bottom: parent.bottom
        anchors.bottomMargin: control.bottomPadding
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.topMargin: control.topPadding
    }
}

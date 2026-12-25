import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import PianolexiaStyle
import Pianolexia

// Window shown instead of Main when Pianolexia initialization fails.
ApplicationWindow {
    id: root

    required property string message

    height: 720
    title: "Pianolexia"
    visible: true
    width: 1280

    background: MainBackground {}

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 20

        Label {
            Layout.alignment: Qt.AlignHCenter
            text: qsTr("Pianolexia cannot start.")
        }

        Surface {
            border.color: Theme.errorColor
            border.width: 2
            implicitHeight: content.implicitHeight + 2 * Theme.paddingL
            implicitWidth: Math.min(640, root.width - 2 * Theme.paddingL)
            radius: Theme.radius
            surfaceColor: Theme.surface

            ColumnLayout {
                id: content

                anchors.fill: parent
                anchors.margins: Theme.paddingL
                spacing: Theme.spacingM

                Label {
                    id: messageLabel

                    Layout.fillWidth: true
                    font: Theme.bodyFont
                    horizontalAlignment: Text.AlignHCenter
                    text: root.message
                    wrapMode: Text.Wrap
                }

                Button {
                    Layout.alignment: Qt.AlignRight
                    text: qsTr("Copy error")
                    onReleased: Pianolexia.copyToClipboard(messageLabel.text)
                }
            }
        }

        Button {
            text: qsTr("Close Pianolexia")
            Layout.alignment: Qt.AlignHCenter
            onReleased: root.close()
        }
    }
}

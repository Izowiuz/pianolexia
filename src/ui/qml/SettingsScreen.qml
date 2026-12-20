import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import PianolexiaStyle

Item {
    id: root

    signal backRequested

    ColumnLayout {
        spacing: Theme.spacingM
        width: Math.min(1200, parent.width - 2 * Theme.spacingL)

        anchors {
            bottom: parent.bottom
            horizontalCenter: parent.horizontalCenter
            margins: Theme.spacingL
            top: parent.top
        }
        RowLayout {
            Label {
                Layout.fillWidth: true
                font: Theme.titleFont
                text: qsTr("Settings")
            }
            Button {
                text: qsTr("Main Menu")

                onClicked: root.backRequested()
            }
        }
        Item {
            Layout.fillHeight: true
        }
    }
}

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import PianolexiaStyle

Item {
    id: root

    signal settingsRequested

    ListModel {
        id: games

        ListElement {
            description: qsTr("Read a note on the staff and play it on the keyboard.")
            tileColor: "#2a8c86"
            title: qsTr("Note trainer")
        }
        ListElement {
            description: qsTr("Read and play a line of notes.")
            tileColor: "#4a5cc4"
            title: qsTr("Sight reading")
        }
        ListElement {
            description: qsTr("Play scales with the correct fingering. Play hands separately, in parallel or contrary motion.")
            tileColor: "#7b4ec2"
            title: qsTr("Scales")
        }
        ListElement {
            description: qsTr("Read a chord symbol or a chord on the staff. Play the chord.")
            tileColor: "#c24d7c"
            title: qsTr("Chords")
        }
        ListElement {
            description: qsTr("Play an interval from its name or by ear.")
            tileColor: "#c4841f"
            title: qsTr("Intervals")
        }
    }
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
            Logo {
                Layout.fillWidth: true
                text: "Pianolexia"
            }
            Button {
                text: qsTr("Statistics")
            }
            Button {
                text: qsTr("Settings")

                onReleased: {
                    root.settingsRequested();
                }
            }
        }
        GridView {
            id: grid

            readonly property int columns: Math.max(1, Math.floor(width / Theme.gameTileSize.width))

            Layout.fillHeight: true
            Layout.fillWidth: true
            cellHeight: Theme.gameTileSize.height
            cellWidth: width / columns
            model: games

            delegate: GameTile {
                height: grid.cellHeight - Theme.spacingL
                width: grid.cellWidth - Theme.spacingL
            }
        }
    }
}
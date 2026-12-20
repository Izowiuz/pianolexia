import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import PianolexiaStyle

Item {
    id: root

    ListModel {
        id: games

        ListElement {
            description: "Read a note on the staff and play it on the keyboard."
            title: "Note trainer"
        }
        ListElement {
            description: "Read and play a line of notes."
            title: "Sight reading"
        }
        ListElement {
            description: "Play scales with the correct fingering. Play hands separately, in parallel or contrary motion."
            title: "Scales"
        }
        ListElement {
            description: "Read a chord symbol or a chord on the staff. Play the chord."
            title: "Chords"
        }
        ListElement {
            description: "Play an interval from its name or by ear."
            title: "Intervals"
        }
    }
    ColumnLayout {
        spacing: Theme.spacingM

        anchors {
            fill: parent
            margins: Theme.spacingL
        }
        RowLayout {
            Logo {
                Layout.fillWidth: true
                text: "Pianolexia"
            }
            Button {
                text: "Statistics"
            }
            Button {
                text: "Settings"
            }
        }
        GridView {
            Layout.fillHeight: true
            Layout.fillWidth: true
            cellHeight: Theme.gameTileSize.height
            cellWidth: Theme.gameTileSize.width
            model: games

            delegate: GameTile {
                height: GridView.view.cellHeight - Theme.spacingM
                width: GridView.view.cellWidth - Theme.spacingM
            }
        }
    }
}
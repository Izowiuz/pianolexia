import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import PianolexiaStyle

// Main menu of Pianolexia

Item {
    id: root

    property bool covering: false

    signal settingsRequested

    ListModel {
        id: games

        ListElement {
            description: qsTr("Read a note on the staff and play it on the keyboard.")
            tileColor: "#2a8c86"
            title: qsTr("Note trainer")
            icon: "qrc:/qt/qml/Pianolexia/ui/images/game-tiles/note-trainer.svg"
        }

        ListElement {
            description: qsTr("Read and play a line of notes.")
            tileColor: "#4a5cc4"
            title: qsTr("Sight reading")
            icon: "qrc:/qt/qml/Pianolexia/ui/images/game-tiles/sight-reading.svg"
        }

        ListElement {
            description: qsTr("Play scales with the correct fingering. Play hands separately, in parallel or contrary motion.")
            tileColor: "#7b4ec2"
            title: qsTr("Scales")
            icon: "qrc:/qt/qml/Pianolexia/ui/images/game-tiles/scales.svg"
        }

        ListElement {
            description: qsTr("Read a chord symbol or a chord on the staff. Play the chord.")
            tileColor: "#c24d7c"
            title: qsTr("Chords")
            icon: "qrc:/qt/qml/Pianolexia/ui/images/game-tiles/chords.svg"
        }

        ListElement {
            description: qsTr("Play an interval from its name or by ear.")
            tileColor: "#c4841f"
            title: qsTr("Intervals")
            icon: "qrc:/qt/qml/Pianolexia/ui/images/game-tiles/intervals.svg"
        }

        ListElement {
            description: qsTr("Listen to a note, an interval or a chord. Play it on the keyboard.")
            tileColor: "#3088d2"
            title: qsTr("Ear training")
            icon: "qrc:/qt/qml/Pianolexia/ui/images/game-tiles/ear-training.svg"
        }

        ListElement {
            description: qsTr("Read a song from the staff and play it.")
            tileColor: "#2a9359"
            title: qsTr("Songs")
            icon: "qrc:/qt/qml/Pianolexia/ui/images/game-tiles/songs.svg"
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

        FlexboxLayout {
            Layout.fillHeight: false
            Layout.fillWidth: true
            Layout.preferredHeight: childrenRect.height
            alignItems: FlexboxLayout.AlignCenter
            gap: Theme.spacingM
            wrap: FlexboxLayout.Wrap
            z: root.covering ? grid.z - 1 : grid.z + 1

            Logo {
                Layout.minimumWidth: implicitWidth
                text: "Pianolexia"
            }

            Item {
                Layout.fillWidth: true
            }

            ProfileHeader {
                Layout.alignment: Qt.AlignHCenter
            }

            Item {
                Layout.fillWidth: true
            }

            RowLayout {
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

                onCoveringChanged: root.covering = covering
            }
        }
    }
}
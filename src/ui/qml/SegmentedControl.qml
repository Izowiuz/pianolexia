import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import QtQuick.Layouts
import PianolexiaStyle

Item {
    id: root

    property int currentIndex: 0
    property alias model: repeater.model

    signal activated(int index)

    implicitHeight: 36
    implicitWidth: row.implicitWidth

    Rectangle {
        anchors.fill: parent
        color: Theme.background
        radius: height / 2
        border.color: Theme.border

        Rectangle {
            id: selection

            readonly property Item selectedSegment: repeater.count > 0 ? repeater.itemAt(root.currentIndex) : null
            readonly property real squeezedSize: row.height * 0.6

            x: (selectedSegment?.x ?? 0) + row.anchors.leftMargin
            anchors.verticalCenter: parent.verticalCenter
            width: selectedSegment?.width ?? 0
            height: selectedSegment?.height ?? 0
            radius: height / 2
            border {
                color: Theme.border
                width: 1
            }

            Behavior on x {
                id: move

                SequentialAnimation {
                    ParallelAnimation {
                        NumberAnimation {
                            target: selection
                            property: "x"
                            to: (selection.x + move.targetValue + selection.width - selection.squeezedSize) / 2
                            duration: Theme.durationL
                            easing.type: Easing.InCubic
                        }
                        NumberAnimation {
                            target: selection
                            property: "width"
                            to: selection.squeezedSize
                            duration: Theme.durationL
                            easing.type: Easing.InCubic
                        }
                        NumberAnimation {
                            target: selection
                            property: "height"
                            to: selection.squeezedSize
                            duration: Theme.durationL
                            easing.type: Easing.InCubic
                        }
                    }
                    ParallelAnimation {
                        NumberAnimation {
                            target: selection
                            property: "x"
                            to: move.targetValue
                            duration: Theme.durationL
                            easing.type: Easing.OutBack
                        }
                        NumberAnimation {
                            target: selection
                            property: "width"
                            to: selection.selectedSegment?.width ?? 0
                            duration: Theme.durationL
                            easing.type: Easing.OutBack
                        }
                        NumberAnimation {
                            target: selection
                            property: "height"
                            to: row.height
                            duration: Theme.durationL
                            easing.type: Easing.OutBack
                        }
                    }
                }
            }

            color: Theme.surface
        }

        RowLayout {
            id: row

            anchors {
                fill: parent
                margins: 2
            }
            Repeater {
                id: repeater

                Item {
                    required property string modelData
                    required property int index
                    readonly property bool selected: root.currentIndex === index

                    Layout.fillHeight: true
                    Layout.fillWidth: true

                    Label {
                        anchors.centerIn: parent
                        text: modelData
                        color: selected || hover.hovered ? Theme.text : Theme.textMuted
                        font.weight: selected ? Font.DemiBold : Font.Normal

                        Behavior on color {
                            ColorAnimation {
                                duration: Theme.durationM
                            }
                        }
                    }

                    HoverHandler {
                        id: hover
                    }

                    TapHandler {
                        onTapped: {
                            root.currentIndex = index;
                            root.activated(index);
                        }
                    }
                }
            }
        }
    }
}

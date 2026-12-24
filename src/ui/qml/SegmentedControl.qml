import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import QtQuick.Layouts
import PianolexiaStyle

// Switch-like, segmented button kinda.

Item {
    id: root

    property int currentIndex: 0
    property alias model: repeater.model

    signal activated(int index)

    implicitHeight: 36
    implicitWidth: row.implicitWidth
    opacity: enabled ? 1 : Theme.disabledOpacity

    Behavior on opacity {
        NumberAnimation {
            duration: Theme.durationM
        }
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.background
        radius: height / 2
        border.color: Theme.borderMuted

        Surface {
            id: selection

            property real position: root.currentIndex
            readonly property int fromIndex: Math.max(0, Math.min(Math.floor(position), repeater.count - 2))
            readonly property Item fromSegment: repeater.count > 0 ? repeater.itemAt(fromIndex) : null
            readonly property Item toSegment: repeater.count > 1 ? repeater.itemAt(fromIndex + 1) : fromSegment
            readonly property real fraction: position - fromIndex

            anchors.verticalCenter: parent.verticalCenter
            height: row.height
            width: fromSegment ? fromSegment.width + (toSegment.width - fromSegment.width) * fraction : 0
            x: row.x + (fromSegment ? fromSegment.x + (toSegment.x - fromSegment.x) * fraction : 0)

            radius: height / 2
            surfaceColor: Theme.surface
            gradient: null
            border.color: hover.hovered ? Theme.borderStrong : Theme.borderMuted

            HoverHandler {
                id: hover

                enabled: root.enabled
            }

            Behavior on position {
                NumberAnimation {
                    duration: Theme.durationL
                    easing.type: Easing.OutBack
                }
            }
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

                        enabled: !selected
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

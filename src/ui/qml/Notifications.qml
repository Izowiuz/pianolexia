pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQml.Models
import PianolexiaStyle
import Pianolexia

// User facing notifications.

Item {
    id: root

    property NotificationsModel model: Pianolexia.notificationCenter.notificationsModel

    property bool expanded: false
    property string latestMessage
    property int latestSeverity: Notification.Info
    readonly property real pillHeight: 60
    readonly property real maxPillWidth: Window.width * 0.6
    property bool hasUnseen: false
    property int highestUnseenSeverity: Notification.Info
    readonly property bool hinting: hover.hovered && !root.expanded && !root.hasUnseen
    readonly property bool open: root.expanded || root.hinting

    function refreshUnseen() {
        root.hasUnseen = unseen.rowCount() > 0;

        if (root.hasUnseen) {
            root.highestUnseenSeverity = unseen.data(unseen.index(0, 0), NotificationsModel.SeverityRole);
        }
    }

    Connections {
        target: unseen

        function onRowsInserted() {
            root.refreshUnseen();
        }
        function onRowsRemoved() {
            root.refreshUnseen();
        }
        function onModelReset() {
            root.refreshUnseen();
        }
        function onLayoutChanged() {
            root.refreshUnseen();
        }
    }

    SortFilterProxyModel {
        id: unseen

        model: root.model
        filters: [
            ValueFilter {
                roleName: "seen"
                value: false
            }
        ]
        sorters: [
            RoleSorter {
                roleName: "severity"
                sortOrder: Qt.DescendingOrder
            }
        ]
    }

    function severityColor(severity: int): color {
        switch (severity) {
        case Notification.Warning:
            return Theme.warningColor;
        case Notification.Error:
            return Theme.errorColor;
        default:
            return Theme.infoColor;
        }
    }

    implicitHeight: pill.height
    implicitWidth: pill.width

    Connections {
        target: root.model

        function onRowsInserted(parent, first, last) {
            const index = root.model.index(0, 0);

            root.latestMessage = root.model.data(index, NotificationsModel.MessageRole);
            root.latestSeverity = root.model.data(index, NotificationsModel.SeverityRole);
            root.expanded = true;
        }

        function onModelReset() {
            if (root.model.rowCount() === 0) {
                root.expanded = false;
                list.close();
            }
        }
    }

    Surface {
        id: pill

        anchors.bottom: parent.bottom
        anchors.right: parent.right
        border.color: root.expanded ? root.severityColor(root.latestSeverity) : Theme.borderMuted
        gradient: null
        height: root.pillHeight
        lightOnBorderOnly: true
        radius: height / 2
        surfaceColor: root.expanded ? Qt.tint(Theme.surfaceMuted, Qt.alpha(root.severityColor(root.latestSeverity), 0.25)) : Theme.surface
        width: root.open ? Math.min(expandedRow.implicitWidth + 2 * 15, root.maxPillWidth) : height
        lightColor: Theme.amberLightColor

        Behavior on width {
            NumberAnimation {
                duration: Theme.durationL
                easing.overshoot: 3
                easing.type: Easing.OutBack
            }
        }

        Rectangle {
            id: pulse

            property real phase: 0

            anchors.centerIn: parent
            color: root.severityColor(root.highestUnseenSeverity)
            height: parent.height
            opacity: 0.55 * (1 - phase)
            radius: width / 2
            scale: 0.3 + 0.7 * phase
            visible: pulseAnimation.running
            width: parent.width

            SequentialAnimation on phase {
                id: pulseAnimation

                loops: Animation.Infinite
                running: root.hasUnseen && !root.expanded

                NumberAnimation {
                    duration: 1600
                    easing.type: Easing.OutExpo
                    from: 0
                    to: 1
                }
                PauseAnimation {
                    duration: 400
                }
            }
        }

        Text {
            anchors.centerIn: parent
            color: root.hasUnseen ? Theme.text : Theme.textMuted
            font.family: root.hasUnseen ? Theme.bodyFont.family : Theme.musicFontFamily
            font.pixelSize: root.hasUnseen ? Theme.bodyFont.pixelSize : root.pillHeight * 0.6
            text: root.hasUnseen ? root.model.unseenCount : "\uE4E5"
            opacity: root.open ? 0 : 1

            Behavior on opacity {
                NumberAnimation {
                    duration: Theme.durationM
                }
            }
        }

        RowLayout {
            id: expandedRow

            anchors.fill: parent
            anchors.leftMargin: 15
            anchors.rightMargin: 15
            opacity: root.open ? 1 : 0
            spacing: Theme.spacingS
            visible: opacity > 0

            Behavior on opacity {
                NumberAnimation {
                    duration: Theme.durationM
                }
            }

            Text {
                Layout.fillWidth: true
                color: Theme.text
                elide: Text.ElideRight
                font.weight: Font.Medium
                text: root.hinting ? qsTr("No new notifications.") : root.latestMessage
            }

            Text {
                color: Theme.dark ? Qt.lighter(root.severityColor(root.latestSeverity), 1.3) : Qt.darker(root.severityColor(root.latestSeverity), 1.6)
                text: "\u2715"
                visible: !root.hinting

                TapHandler {
                    onTapped: {
                        root.model.markSeen(0);
                        root.expanded = false;
                    }
                }
            }
        }

        HoverHandler {
            id: hover

            enabled: root.enabled
        }

        TapHandler {
            enabled: !root.expanded
            onTapped: {
                if (list.visible) {
                    list.close();
                } else if (root.model.rowCount() > 0) {
                    list.open();
                }
            }
        }
    }

    Popup {
        id: list

        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
        height: Math.min(implicitHeight, 400)
        padding: Theme.paddingS
        parent: pill
        transformOrigin: Item.BottomRight
        width: 320
        x: pill.width - width
        y: -height - Theme.spacingS

        enter: Transition {
            NumberAnimation {
                property: "scale"
                from: 0.9
                to: 1
                duration: Theme.durationL
                easing.type: Easing.OutBack
                easing.overshoot: 3
            }

            NumberAnimation {
                property: "opacity"
                from: 0
                to: 1
                duration: Theme.durationM
                easing.type: Easing.OutCubic
            }
        }

        exit: Transition {
            NumberAnimation {
                property: "scale"
                to: 0.95
                duration: Theme.durationM
                easing.type: Easing.InCubic
            }

            NumberAnimation {
                property: "opacity"
                to: 0
                duration: Theme.durationM
                easing.type: Easing.InCubic
            }
        }

        background: Surface {
            border.color: Theme.borderMuted
            gradient: null
            radius: Theme.radius
            surfaceColor: Theme.surface
        }

        contentItem: ColumnLayout {
            spacing: Theme.spacingS

            Text {
                Layout.alignment: Qt.AlignRight
                Layout.rightMargin: Theme.paddingS
                color: closeAllHover.hovered ? Theme.text : Theme.textMuted
                text: "\u2715"

                HoverHandler {
                    id: closeAllHover
                }

                TapHandler {
                    onTapped: root.model.clear()
                }
            }

            ListView {
                id: listView

                Layout.fillHeight: true
                Layout.fillWidth: true
                clip: true
                implicitHeight: contentHeight
                model: root.model
                spacing: Theme.spacingS
                verticalLayoutDirection: ListView.BottomToTop

                delegate: ItemDelegate {
                    id: entry

                    required property int index
                    required property string message
                    required property int severity
                    required property date timestamp
                    required property bool seen

                    width: ListView.view.width

                    onHoveredChanged: {
                        if (entry.hovered && !entry.seen) {
                            root.model.markSeen(entry.index);
                        }
                    }

                    onClicked: Pianolexia.copyToClipboard(entry.message)

                    contentItem: RowLayout {
                        spacing: Theme.spacingS

                        Rectangle {
                            Layout.alignment: Qt.AlignTop
                            Layout.topMargin: 5
                            color: root.severityColor(entry.severity)
                            implicitHeight: 8
                            implicitWidth: 8
                            radius: 4
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2

                            Text {
                                color: Theme.textMuted
                                font.pixelSize: 12
                                text: entry.timestamp.toLocaleTimeString(Qt.locale(), Locale.ShortFormat)
                            }

                            Text {
                                Layout.fillWidth: true
                                color: Theme.text
                                font.weight: entry.seen ? Font.Normal : Font.DemiBold
                                text: entry.message
                                wrapMode: Text.WordWrap
                            }
                        }
                    }
                }
            }
        }
    }
}

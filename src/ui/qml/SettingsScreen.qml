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

        ColumnLayout {
            ScrollView {
                id: scroll

                Layout.fillHeight: true
                Layout.fillWidth: true

                Flickable {
                    boundsBehavior: Flickable.StopAtBounds
                    clip: true
                    contentHeight: content.implicitHeight
                    contentWidth: width
                    flickDeceleration: 8000

                    ColumnLayout {
                        id: content

                        spacing: Theme.spacingL
                        width: scroll.availableWidth

                        Pane {
                            Layout.fillWidth: true

                            ColumnLayout {
                                anchors.fill: parent
                                spacing: Theme.spacingS

                                RowLayout {
                                    FieldLabel {
                                        Layout.fillWidth: true
                                        text: qsTr("Preview")
                                    }
                                    Button {
                                        text: qsTr("Reset appearance")
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 160
                                    color: "black"
                                    radius: Theme.radius
                                }
                            }
                        }

                        GridLayout {
                            Layout.fillWidth: true
                            columnSpacing: Theme.spacingL
                            columns: Math.max(1, Math.min(3, Math.floor(width / 300)))
                            rowSpacing: Theme.spacingL

                            Group {
                                title: qsTr("General")

                                Field {
                                    label: qsTr("Language")

                                    SegmentedControl {
                                        Layout.fillWidth: true
                                        model: ["English", "Polski"]
                                    }
                                }

                                ComboBoxField {
                                    label: qsTr("Apply to")

                                    model: ListModel {
                                        ListElement {
                                            name: "a"
                                        }

                                        ListElement {
                                            name: "b"
                                        }

                                        ListElement {
                                            name: "c"
                                        }
                                    }
                                }
                                Field {
                                    label: qsTr("MIDI input")
                                }
                                Field {
                                    label: qsTr("Note names")
                                }
                                Field {
                                    label: qsTr("Wrong note sound")
                                }
                                Field {
                                    label: qsTr("On-screen keyboard")
                                }
                                Field {
                                    label: qsTr("Keyboard size")
                                }
                                Field {
                                    label: qsTr("Key labels")
                                }
                                Field {
                                    label: qsTr("Keyboard sound")
                                }
                                Field {
                                    label: qsTr("Theme")
                                }
                            }

                            Group {
                                title: qsTr("Colors")

                                GridLayout {

                                    Layout.fillWidth: true
                                    columnSpacing: Theme.spacingM
                                    columns: Math.max(1, Math.floor(width / 165))
                                    rowSpacing: Theme.spacingM

                                    ColorField {
                                        label: qsTr("Accent color")
                                    }
                                    ColorField {
                                        label: qsTr("Background color")
                                    }
                                    ColorField {
                                        label: qsTr("Card color")
                                    }
                                    ColorField {
                                        label: qsTr("Note color")
                                    }
                                    ColorField {
                                        label: qsTr("Current note color")
                                    }
                                    ColorField {
                                        label: qsTr("Hit color")
                                    }
                                    ColorField {
                                        label: qsTr("Wrong note color")
                                    }
                                    ColorField {
                                        label: qsTr("Cursor color")
                                    }
                                    ColorField {
                                        label: qsTr("Right hand")
                                    }
                                    ColorField {
                                        label: qsTr("Left hand")
                                    }
                                }
                            }

                            Group {
                                title: qsTr("Cursor and staff")

                                Field {
                                    label: qsTr("Cursor opacity")
                                }
                                Field {
                                    label: qsTr("Cursor width")
                                }
                                Field {
                                    label: qsTr("Staff size")
                                }
                                Field {
                                    label: qsTr("Staff line width")
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    component ComboBoxField: Field {
        property alias model: comboBox.model

        ComboBox {
            id: comboBox
            Layout.fillWidth: true
        }
    }

    component ColorField: RowLayout {
        property alias label: label.text

        Layout.fillWidth: true
        spacing: Theme.spacingS

        Rectangle {
            Layout.preferredHeight: 32
            Layout.preferredWidth: 32
            color: Theme.line
            radius: 16
        }

        FieldLabel {
            id: label

            Layout.fillWidth: true
            wrapMode: Text.WordWrap
        }
    }

    component Field: ColumnLayout {
        property alias label: label.text

        Layout.fillWidth: true
        spacing: Theme.spacingS

        FieldLabel {
            id: label
        }
    }

    component FieldLabel: Label {
        color: Theme.textMuted
        font.pixelSize: 14
        font.weight: Font.DemiBold
    }

    component Group: Pane {
        default property alias content: column.data
        property alias title: title.text

        Layout.alignment: Qt.AlignTop
        Layout.fillWidth: true

        ColumnLayout {
            id: column

            anchors.fill: parent
            spacing: Theme.spacingM

            Label {
                id: title

                font: Theme.headingFont
            }
        }
    }
}

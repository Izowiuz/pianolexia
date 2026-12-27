import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import PianolexiaStyle
import Pianolexia

Item {
    id: root

    signal backRequested

    ListModel {
        id: gamesModel

        ListElement {
            name: qsTr("All")
        }

        ListElement {
            name: qsTr("Note trainer")
        }

        ListElement {
            name: qsTr("Sight reading")
        }

        ListElement {
            name: qsTr("Scales")
        }

        ListElement {
            name: qsTr("Chords")
        }

        ListElement {
            name: qsTr("Intervals")
        }

        ListElement {
            name: qsTr("Ear training")
        }

        ListElement {
            name: qsTr("Songs")
        }
    }

    ListModel {
        id: languagesModel

        ListElement {
            name: "English"
        }

        ListElement {
            name: "Polski"
        }
    }

    ListModel {
        id: noteNamesModel

        ListElement {
            name: qsTr("English (C4)")
        }

        ListElement {
            name: qsTr("Polish (c1)")
        }
    }

    ListModel {
        id: keyboardSizeModel

        ListElement {
            name: qsTr("auto")
        }

        ListElement {
            name: "49"
        }

        ListElement {
            name: "61"
        }

        ListElement {
            name: "76"
        }

        ListElement {
            name: "88"
        }
    }

    ListModel {
        id: keyLabelsModel

        ListElement {
            name: qsTr("off")
        }

        ListElement {
            name: qsTr("C only")
        }

        ListElement {
            name: qsTr("on")
        }
    }

    ListModel {
        id: themeModel

        ListElement {
            name: qsTr("System")
        }

        ListElement {
            name: qsTr("Light")
        }

        ListElement {
            name: qsTr("Dark")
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
                                        text: qsTr("Staff preview")
                                    }
                                    Button {
                                        text: qsTr("Reset staff appearance")
                                    }
                                }

                                MusicalSystem {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 240

                                    linesColor: Theme.text
                                    staffSpace: staffSpaceSlider.value
                                    linesThickness: staffLinesThicknessSlider.value
                                    fontFamily: Theme.musicFontFamily
                                }
                            }
                        }

                        GridLayout {
                            Layout.fillWidth: true
                            columnSpacing: Theme.spacingL
                            columns: Math.max(1, Math.min(3, Math.floor(width / 300)))
                            rowSpacing: Theme.spacingL

                            Group {
                                id: generalGroup

                                title: qsTr("General")
                                Layout.fillWidth: true
                                Layout.preferredWidth: 250

                                ComboBoxField {
                                    label: qsTr("Language")
                                    model: languagesModel
                                }

                                SegmentedField {
                                    label: qsTr("Theme")
                                    model: themeModel
                                    currentIndex: Theme.colorScheme
                                    onActivated: index => Theme.colorScheme = index
                                }

                                ComboBoxField {
                                    label: qsTr("MIDI input")
                                    model: Pianolexia.midiEngine.inputs
                                    currentIndex: Pianolexia.midiEngine.inputs.indexOf(Pianolexia.midiEngine.selectedInput)
                                    onActivated: index => Pianolexia.midiEngine.selectedInput = Pianolexia.midiEngine.inputs[index]
                                }

                                ComboBoxField {
                                    label: qsTr("Apply to")
                                    model: gamesModel
                                }

                                ComboBoxField {
                                    label: qsTr("Note names")
                                    model: noteNamesModel
                                }

                                SwitchField {
                                    label: qsTr("Wrong note sound")
                                }

                                SwitchField {
                                    id: osk

                                    label: qsTr("On-screen keyboard")
                                }

                                ComboBoxField {
                                    label: qsTr("Keyboard size")
                                    enabled: osk.checked
                                    model: keyboardSizeModel
                                }

                                SegmentedField {
                                    label: qsTr("Key labels")
                                    enabled: osk.checked
                                    model: keyLabelsModel
                                }

                                SwitchField {
                                    label: qsTr("Keyboard sound")
                                    enabled: osk.checked
                                }
                            }

                            Group {
                                id: colorsGroup

                                title: qsTr("Colors")
                                Layout.fillWidth: true
                                Layout.preferredWidth: generalGroup.Layout.preferredWidth * 2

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
                                id: staffGroup

                                Layout.fillWidth: true
                                Layout.preferredWidth: 250

                                title: qsTr("Cursor and staff")

                                SliderField {
                                    label: qsTr("Cursor opacity")
                                    from: 0.05
                                    to: 1
                                    stepSize: 0.05
                                    value: 0.35
                                    decimals: 2
                                }

                                SliderField {
                                    label: qsTr("Cursor width")
                                    from: 1
                                    to: 12
                                    stepSize: 0.5
                                    value: 3
                                    decimals: 1
                                }

                                SliderField {
                                    id: staffSpaceSlider

                                    label: qsTr("Staff space")
                                    from: 8
                                    to: 40
                                    stepSize: 1
                                    value: 30
                                }

                                SliderField {
                                    id: staffLinesThicknessSlider

                                    label: qsTr("Staff line thickness")
                                    from: 1
                                    to: 4
                                    stepSize: 1
                                    value: 2
                                    decimals: 1
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    component SliderField: Field {
        id: root

        property alias snapMode: control.snapMode
        property alias from: control.from
        property alias to: control.to
        property alias stepSize: control.stepSize
        property alias value: control.value
        property alias decimals: control.decimals

        Slider {
            id: control

            Layout.fillWidth: true
        }
    }

    component SegmentedField: Field {
        id: root

        property alias model: control.model
        property alias currentIndex: control.currentIndex

        signal activated(int index)

        SegmentedControl {
            id: control

            Layout.fillWidth: true
            onActivated: index => root.activated(index)
        }
    }

    component SwitchField: Field {
        id: root

        property alias checked: control.checked

        Switch {
            id: control
        }
    }

    component ComboBoxField: Field {
        id: root

        property alias model: control.model
        property alias currentIndex: control.currentIndex

        signal activated(int index)

        ComboBox {
            id: control

            Layout.fillWidth: true

            onActivated: function (index) {
                root.activated(index);
            }
        }
    }

    component ColorField: ColumnLayout {
        id: root

        property alias label: label.text

        Layout.fillWidth: true
        spacing: Theme.spacingS

        FieldLabel {
            id: label

            Layout.fillWidth: true
            wrapMode: Text.WordWrap
        }

        Rectangle {
            Layout.preferredHeight: 32
            Layout.preferredWidth: 32
            color: Theme.surface
            border.color: Theme.borderMuted
            radius: 16
        }
    }

    component Field: ColumnLayout {
        id: root

        property alias label: label.text

        Layout.fillWidth: true
        spacing: Theme.spacingS

        FieldLabel {
            id: label
        }
    }

    component FieldLabel: Label {
        id: root

        color: Theme.textMuted
        font.pixelSize: 14
        font.weight: Font.DemiBold
    }

    component Group: Pane {
        id: root

        default property alias content: column.data
        property alias title: title.text

        Layout.alignment: Qt.AlignTop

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

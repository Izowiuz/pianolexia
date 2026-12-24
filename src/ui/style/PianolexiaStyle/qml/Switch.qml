import QtQuick
import QtQuick.Templates as T
import PianolexiaStyle

// Pianolexia styled Switch. Based on SegmentedControl

T.Switch {
    id: control

    property string checkedText: qsTr("on")
    property string uncheckedText: qsTr("off")

    hoverEnabled: control.enabled
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, implicitContentHeight + topPadding + bottomPadding, implicitIndicatorHeight + topPadding + bottomPadding)
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, implicitContentWidth + leftPadding + rightPadding)
    padding: 0
    spacing: Theme.spacingS
    opacity: enabled ? 1 : Theme.disabledOpacity

    Behavior on opacity {
        NumberAnimation {
            duration: Theme.durationM
        }
    }

    indicator: Rectangle {
        id: track

        readonly property real inset: 2
        readonly property real segmentWidth: (width - 2 * inset) / 2

        border.color: Theme.borderMuted
        color: Theme.background
        implicitHeight: 36
        implicitWidth: 2 * (Math.max(onMetrics.advanceWidth, offMetrics.advanceWidth) + 2 * 15) + 2 * inset
        width: control.text.length > 0 ? implicitWidth : control.availableWidth
        radius: height / 2
        x: control.mirrored ? control.width - width - control.rightPadding : control.leftPadding
        y: control.topPadding + (control.availableHeight - height) / 2

        TextMetrics {
            id: onMetrics

            font.family: control.font.family
            font.pixelSize: control.font.pixelSize
            font.weight: Font.DemiBold
            text: onLabel.text
        }

        TextMetrics {
            id: offMetrics

            font.family: control.font.family
            font.pixelSize: control.font.pixelSize
            font.weight: Font.DemiBold
            text: offLabel.text
        }

        Surface {
            id: pill

            property real segment: control.checked ? 0 : 1

            border.color: control.hovered ? Theme.borderStrong : Theme.borderMuted
            gradient: null
            height: track.height - 2 * track.inset
            radius: height / 2
            surfaceColor: Theme.surface
            width: track.segmentWidth
            x: track.inset + segment * track.segmentWidth
            y: track.inset

            Behavior on segment {
                NumberAnimation {
                    duration: Theme.durationL
                    easing.type: Easing.OutBack
                }
            }
        }

        Text {
            id: onLabel

            anchors.verticalCenter: parent.verticalCenter
            color: control.checked ? Theme.text : Theme.textMuted
            font.family: control.font.family
            font.pixelSize: control.font.pixelSize
            font.weight: control.checked ? Font.DemiBold : Font.Normal
            horizontalAlignment: Text.AlignHCenter
            text: control.checkedText
            width: track.segmentWidth
            x: track.inset

            Behavior on color {
                ColorAnimation {
                    duration: Theme.durationM
                }
            }
        }

        Text {
            id: offLabel

            anchors.verticalCenter: parent.verticalCenter
            color: !control.checked ? Theme.text : Theme.textMuted
            font.family: control.font.family
            font.pixelSize: control.font.pixelSize
            font.weight: !control.checked ? Font.DemiBold : Font.Normal
            horizontalAlignment: Text.AlignHCenter
            text: control.uncheckedText
            width: track.segmentWidth
            x: track.inset + track.segmentWidth

            Behavior on color {
                ColorAnimation {
                    duration: Theme.durationM
                }
            }
        }
    }

    contentItem: Text {
        readonly property real indicatorSpace: control.indicator.implicitWidth + (control.text.length > 0 ? control.spacing : 0)

        color: Theme.text
        font: control.font
        leftPadding: !control.mirrored ? indicatorSpace : 0
        rightPadding: control.mirrored ? indicatorSpace : 0
        text: control.text
        verticalAlignment: Text.AlignVCenter
    }
}

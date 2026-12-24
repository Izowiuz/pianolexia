pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Templates as T
import PianolexiaStyle

// Pianolexia styled ComboBox.

T.ComboBox {
    id: control

    bottomPadding: 7
    font.weight: Font.Medium
    hoverEnabled: control.enabled
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, implicitContentHeight + topPadding + bottomPadding, implicitIndicatorHeight + topPadding + bottomPadding)
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, implicitContentWidth + leftPadding + rightPadding)
    leftPadding: 15
    rightPadding: 15 + indicator.width + spacing
    spacing: Theme.spacingS
    topPadding: 7
    opacity: enabled ? 1 : Theme.disabledOpacity

    Behavior on opacity {
        NumberAnimation {
            duration: Theme.durationM
        }
    }

    background: Surface {
        border.color: control.hovered || control.popup.visible ? Theme.borderStrong : Theme.borderMuted
        lightOnHoverOnly: true
        surfaceColor: Theme.surface
        radius: height / 2
        gradient: null

        scale: control.pressed ? 0.95 : 1

        Behavior on scale {
            id: press

            NumberAnimation {
                duration: press.targetValue < 1 ? Theme.durationL : Theme.durationM
                easing.type: press.targetValue < 1 ? Easing.OutCubic : Easing.OutBack
                easing.overshoot: 3
            }
        }
    }

    contentItem: Text {
        color: Theme.text
        elide: Text.ElideRight
        font: control.font
        text: control.displayText
        verticalAlignment: Text.AlignVCenter
    }

    indicator: Text {
        x: control.width - width - 15
        y: (control.height - height) / 2
        color: Theme.textMuted
        font: control.font
        rotation: control.popup.visible ? 180 : 0
        text: "\u25BE"

        Behavior on rotation {
            NumberAnimation {
                duration: Theme.durationM
                easing.type: Easing.OutCubic
            }
        }
    }

    delegate: ItemDelegate {
        required property var model
        required property int index

        font.weight: control.currentIndex === index ? Font.DemiBold : Font.Normal
        highlighted: control.highlightedIndex === index
        hoverEnabled: control.hoverEnabled
        text: model[control.textRole]
        width: ListView.view.width
    }

    popup: T.Popup {
        bottomMargin: Theme.spacingS
        font: control.font
        height: Math.min(contentItem.implicitHeight + topPadding + bottomPadding, control.Window.height - topMargin - bottomMargin)
        padding: Theme.paddingS / 2
        topMargin: Theme.spacingS
        width: control.width
        y: control.height + Theme.spacingS

        background: Surface {
            border.color: Theme.borderMuted
            surfaceColor: Theme.surface
            radius: Theme.radius
            gradient: null
        }

        contentItem: ListView {
            clip: true
            currentIndex: control.highlightedIndex
            highlightMoveDuration: 0
            implicitHeight: contentHeight
            model: control.delegateModel
        }

        transformOrigin: Item.Top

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
    }
}

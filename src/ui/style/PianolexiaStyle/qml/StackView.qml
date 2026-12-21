import QtQuick
import QtQuick.Templates as T

// Pianolexia styled StackView.

T.StackView {
    id: control

    readonly property int duration: 250
    readonly property real shift: 24

    replaceEnter: pushEnter
    replaceExit: pushExit

    popEnter: Transition {
        OpacityAnimator {
            duration: control.duration
            easing.type: Easing.OutCubic
            from: 0
            to: 1
        }
        XAnimator {
            duration: control.duration
            easing.type: Easing.OutCubic
            from: -control.shift
            to: 0
        }
    }
    popExit: Transition {
        OpacityAnimator {
            duration: control.duration
            easing.type: Easing.OutCubic
            from: 1
            to: 0
        }
        XAnimator {
            duration: control.duration
            easing.type: Easing.OutCubic
            from: 0
            to: control.shift
        }
    }
    pushEnter: Transition {
        OpacityAnimator {
            duration: control.duration
            easing.type: Easing.OutCubic
            from: 0
            to: 1
        }
        XAnimator {
            duration: control.duration
            easing.type: Easing.OutCubic
            from: control.shift
            to: 0
        }
    }
    pushExit: Transition {
        OpacityAnimator {
            duration: control.duration
            easing.type: Easing.OutCubic
            from: 1
            to: 0
        }
        XAnimator {
            duration: control.duration
            easing.type: Easing.OutCubic
            from: 0
            to: -control.shift
        }
    }
}

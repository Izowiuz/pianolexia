import QtQuick
import QtQuick.Controls

import Pianolexia

ApplicationWindow {
    height: 720
    title: "Pianolexia"
    visible: true
    width: 1280

    StackView {
        id: stack

        anchors.fill: parent
        initialItem: startScreen
    }
    Component {
        id: startScreen

        StartScreen {
            onSettingsRequested: stack.push(settingsScreen)
        }
    }
    Component {
        id: settingsScreen

        SettingsScreen {
            onBackRequested: stack.pop()
        }
    }
}

import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import QtQuick.Layouts
import PianolexiaStyle
import Pianolexia

ApplicationWindow {
    height: 720
    title: "Pianolexia"
    visible: true
    width: 1280

    background: MainBackground {}

    // Main stack of the Pianolexia.
    StackView {
        id: stack

        anchors.fill: parent
        initialItem: startScreen
    }

    // Startup screen.
    Component {
        id: startScreen

        StartScreen {
            onSettingsRequested: stack.push(settingsScreen)
        }
    }

    // Settings.
    Component {
        id: settingsScreen

        SettingsScreen {
            onBackRequested: stack.pop()
        }
    }

    // Elements drawn into LightField will be used to create "highlight" effects in the QML scene
    // with a help of Light. Every LightReceiver will then be lighted up accordingly.
    LightField {
        id: lightField

        anchors.fill: parent

        RectangularShadow {
            blur: 120
            color: Theme.mainLightColor
            height: 120
            radius: 60
            width: 120
            x: Light.position.x - (width / 2)
            y: Light.position.y - (height / 2)
        }
    }

    // I want to draw constant light following mouse cursor.
    // This guy here makes "following" part possible when using mouse.
    HoverHandler {
        onPointChanged: {
            Light.position = point.position;
        }
    }

    Component.onCompleted: {
        // Listen. Listen traveler. I know that singletons are bad,
        // but they are also handy and I do not know different technique for QML usage.
        Light.lightField = lightField;
    }

    ColumnLayout {
        anchors {
            top: parent.top
            left: parent.left
            margins: 40
        }

        Button {
            text: "ERROR"
            onReleased: {
                Pianolexia.notificationCenter.notificationsModel.prepend(Notification.Error, "Lalala >:[");
            }
        }

        Button {
            text: "WARNING"
            onReleased: {
                Pianolexia.notificationCenter.notificationsModel.prepend(Notification.Warning, "Lalala >:|");
            }
        }

        Button {
            text: "INFO"
            onReleased: {
                Pianolexia.notificationCenter.notificationsModel.prepend(Notification.Info, "Lalala :]");
            }
        }
    }

    Notifications {
        anchors {
            right: parent.right
            bottom: parent.bottom
            margins: 40
        }
    }
}

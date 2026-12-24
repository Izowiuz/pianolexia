# QML style singletons
set_source_files_properties(
    "PianolexiaStyle/qml/Theme.qml"
    "PianolexiaStyle/qml/Light.qml"
PROPERTIES
    QT_QML_SINGLETON_TYPE TRUE
)

# QML style module
qt_add_qml_module(
    pianolexia_style STATIC
URI
    PianolexiaStyle
QML_FILES
    "PianolexiaStyle/qml/Theme.qml"
    "PianolexiaStyle/qml/Pane.qml"
    "PianolexiaStyle/qml/Button.qml"
    "PianolexiaStyle/qml/Label.qml"
    "PianolexiaStyle/qml/StackView.qml"
    "PianolexiaStyle/qml/Surface.qml"
    "PianolexiaStyle/qml/Light.qml"
    "PianolexiaStyle/qml/LightReceiver.qml"
    "PianolexiaStyle/qml/LightField.qml"
    "PianolexiaStyle/qml/ComboBox.qml"
    "PianolexiaStyle/qml/ItemDelegate.qml"
    "PianolexiaStyle/qml/Switch.qml"
    "PianolexiaStyle/qml/ScrollBar.qml"
    "PianolexiaStyle/qml/ScrollView.qml"
    "PianolexiaStyle/qml/Slider.qml"
    "PianolexiaStyle/qml/ToolTip.qml"
    "PianolexiaStyle/qml/ApplicationWindow.qml"
IMPORTS
    QtQuick.Controls.Basic
RESOURCES
    "PianolexiaStyle/fonts/Bravura.otf"
)

# QML style shaders
qt_add_shaders(
pianolexia_style
    "pianolexia_style_shaders"
BATCHABLE
PREFIX
    "/qt/qml/PianolexiaStyle"
FILES
    "PianolexiaStyle/shaders/light-receiver.vert"
    "PianolexiaStyle/shaders/light-receiver.frag"
)
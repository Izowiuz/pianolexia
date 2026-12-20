set_source_files_properties(
    "PianolexiaStyle/qml/Theme.qml"
PROPERTIES
    QT_QML_SINGLETON_TYPE TRUE
)

qt_add_qml_module(
    pianolexia_style
STATIC
URI
    PianolexiaStyle
QML_FILES
    "PianolexiaStyle/qml/Theme.qml"
    "PianolexiaStyle/qml/Pane.qml"
    "PianolexiaStyle/qml/Button.qml"
    "PianolexiaStyle/qml/Label.qml"
    "PianolexiaStyle/qml/StackView.qml"
    "PianolexiaStyle/qml/ApplicationWindow.qml"
IMPORTS
    QtQuick.Controls.Basic
RESOURCES
    "PianolexiaStyle/fonts/Bravura.otf"
)


qt_add_executable(
    pianolexia
    "Main.cpp"
)

qt_add_qml_module(
    pianolexia
URI
    Pianolexia
QML_FILES
    "ui/qml/Main.qml"
SOURCES
    "midi/MidiEngine.hpp"
    #"midi/RtMidiEngine.hpp"
    #"midi/RtMidiEngine.cpp"
)

target_link_libraries(
    pianolexia
PRIVATE
    Qt6::Quick
)

qt_add_executable(
        pianolexia
        "Main.cpp"
)

# Version file
configure_file(
    "${PROJECT_SOURCE_DIR}/cmake/Version.hpp.in"
    "${PROJECT_BINARY_DIR}/generated/Version.hpp"
    @ONLY
)
target_include_directories(
    pianolexia
PRIVATE
    "${PROJECT_BINARY_DIR}/generated"
)

qt_add_qml_module(
    pianolexia
URI
    Pianolexia
NO_IMPORT_SCAN
QML_FILES
    "ui/qml/Main.qml"
SOURCES
    "Pianolexia.hpp"
    "Pianolexia.cpp"
    "Logging.hpp"
    "Logging.cpp"
    "midi/MidiEngine.hpp"
    "midi/LibreMidiEngine.hpp"
    "midi/LibreMidiEngine.cpp"
)

target_link_libraries(
    pianolexia
PRIVATE
    Qt6::Quick
    libremidi
    spdlog::spdlog
)

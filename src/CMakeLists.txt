qt_add_executable(
    pianolexia
    "Main.cpp"
)

# Static plugin on my style and theme
add_subdirectory("ui/style")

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
    # QTBUG-93443: generated QML type registration includes headers by file name only.
    "${CMAKE_CURRENT_SOURCE_DIR}/midi"
    "${CMAKE_CURRENT_SOURCE_DIR}/notification"
    "${CMAKE_CURRENT_SOURCE_DIR}/profile"
)


qt_add_qml_module(
    pianolexia
URI
    Pianolexia
NO_IMPORT_SCAN
QML_FILES
    "ui/qml/Main.qml"
    "ui/qml/GameTile.qml"
    "ui/qml/Logo.qml"
    "ui/qml/StartScreen.qml"
    "ui/qml/SettingsScreen.qml"
    "ui/qml/SegmentedControl.qml"
    "ui/qml/MainBackground.qml"
    "ui/qml/Notifications.qml"
    "ui/qml/StartupError.qml"
    "ui/qml/ProfileHeader.qml"
SOURCES
    "Pianolexia.hpp"
    "Pianolexia.cpp"
    "Logging.hpp"
    "Logging.cpp"
    "midi/MidiEngine.hpp"
    "midi/LibreMidiEngine.hpp"
    "midi/LibreMidiEngine.cpp"
    "profile/Profile.hpp"
    "profile/ProfileManager.hpp"
    "profile/ProfileManager.cpp"
    "profile/Settings.hpp"
    "profile/Settings.cpp"
    "profile/ProfilesModel.hpp"
    "profile/ProfilesModel.cpp"
    "notification/Notification.hpp"
    "notification/NotificationCenter.hpp"
    "notification/NotificationCenter.cpp"
    "notification/NotificationsModel.hpp"
    "notification/NotificationsModel.cpp"
RESOURCES
    "ui/images/game-tiles/chords.svg"
    "ui/images/game-tiles/ear-training.svg"
    "ui/images/game-tiles/intervals.svg"
    "ui/images/game-tiles/note-trainer.svg"
    "ui/images/game-tiles/scales.svg"
    "ui/images/game-tiles/sight-reading.svg"
    "ui/images/game-tiles/songs.svg"
)

target_link_libraries(
    pianolexia
PRIVATE
    Qt6::Quick
    Qt6::QuickControls2
    libremidi
    spdlog::spdlog
    pianolexia_style
    pianolexia_styleplugin
)

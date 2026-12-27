pragma Singleton

// Pianolexia theme definitions.

import QtQuick

QtObject {
    // Unknown = follow the system
    property int colorScheme: Qt.ColorScheme.Unknown
    readonly property bool dark: colorScheme === Qt.ColorScheme.Unknown ? Qt.styleHints.colorScheme === Qt.ColorScheme.Dark : colorScheme === Qt.ColorScheme.Dark

    // Colors.
    readonly property color accent: dark ? "#4277a0" : "#3b6e8f"
    readonly property color background: dark ? "#16191e" : "#eceff3"
    readonly property color borderMuted: dark ? "#2e333b" : "#dde2e8"
    readonly property color border: Qt.tint(borderMuted, Qt.alpha(borderStrong, 0.5))
    readonly property color borderStrong: dark ? "#8a909a" : "#6b7079"
    readonly property color surface: dark ? "#20242b" : "#ffffff"
    readonly property color surfaceMuted: Qt.tint(background, Qt.alpha(surface, 0.5))
    readonly property color text: dark ? "#e6e8eb" : "#1a1c20"
    readonly property color textMuted: dark ? "#9aa1ab" : "#6b7079"
    readonly property color textOnAccent: "#ffffff"
    readonly property color mainLightColor: "#ffffff"
    readonly property color infoColor: dark ? "#5b93b8" : "#3b6e8f"
    readonly property color warningColor: dark ? "#d19a45" : "#9d691c"
    readonly property color errorColor: dark ? "#d9705f" : "#b04a3f"
    readonly property color amberLightColor: dark ? "#e0a040" : "#c4841f"

    // Fonts.
    readonly property font bodyFont: Qt.font({
        pixelSize: 16
    })
    readonly property font headingFont: Qt.font({
        pixelSize: 18,
        bold: true
    })
    readonly property font titleFont: Qt.font({
        pixelSize: 50,
        bold: true,
        color: Theme.text
    })
    readonly property string musicFontFamily: musicFontLoader.name
    readonly property FontLoader musicFontLoader: FontLoader {
        source: Qt.resolvedUrl("../fonts/Bravura.otf")
    }

    // Padding and spacing.
    readonly property int paddingL: 24
    readonly property int paddingM: 16
    readonly property int paddingS: 8
    readonly property int spacingL: 24
    readonly property int spacingM: 16
    readonly property int spacingS: 8

    // Sizes.
    readonly property size gameTileSize: Qt.size(260, 334)
    readonly property int radius: 14

    // Animations.
    readonly property int durationL: 300
    readonly property int durationM: 150
    readonly property int durationS: 50

    // Opacity.
    readonly property real disabledOpacity: 0.4
}

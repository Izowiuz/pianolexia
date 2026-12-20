pragma Singleton

import QtQuick

QtObject {
    readonly property color accent: "#2f5d62"
    readonly property color background: "#eceff3"
    readonly property font bodyFont: Qt.font({
        pixelSize: 16
    })
    readonly property size gameTileSize: Qt.size(260, 334)
    readonly property font headingFont: Qt.font({
        pixelSize: 18,
        bold: true
    })
    readonly property color line: "#dde2e8"
    readonly property string musicFontFamily: musicFontLoader.name
    readonly property FontLoader musicFontLoader: FontLoader {
        source: Qt.resolvedUrl("../fonts/Bravura.otf")
    }
    readonly property int paddingL: 24
    readonly property int paddingM: 16
    readonly property int paddingS: 8
    readonly property int radius: 14
    readonly property int spacingL: 24
    readonly property int spacingM: 16
    readonly property int spacingS: 8
    readonly property color surface: "#ffffff"
    readonly property color text: "#1a1c20"
    readonly property color textMuted: "#6b7079"
    readonly property font titleFont: Qt.font({
        pixelSize: 44,
        bold: true
    })
}

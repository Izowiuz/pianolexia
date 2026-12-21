import QtQuick

// Source of global "highlights" in Pianolexia. Short story is:
// I draw stuff here and texture from lightShaderEffectSource is used to
// generate light information to be consumed by LightReceivers.

Item {
    // I want to inject objects directly into light field data ...
    default property alias lights: lightField?.data

    // ... and I want to be actually use ShaderEffectSource as a texture
    readonly property alias lightFieldTexture: lightShaderEffectSource

    Item {
        id: lightField

        anchors.fill: parent
    }

    ShaderEffectSource {
        id: lightShaderEffectSource

        anchors.fill: parent
        visible: false
        hideSource: true
        sourceItem: lightField
    }
}
import QtQuick
import PianolexiaStyle

// Object receiving light information from LightField.

ShaderEffect {
    id: receiver

    required property Item source
    property real intensity: 1.0
    property real maskThreshold: 1.0
    readonly property ShaderEffectSource lightField: Light.lightField?.lightFieldTexture ?? null
    readonly property ShaderEffectSource mask: maskTexture
    property color lightColor: "white"

    vertexShader: "qrc:/qt/qml/PianolexiaStyle/PianolexiaStyle/shaders/light-receiver.vert.qsb"
    fragmentShader: "qrc:/qt/qml/PianolexiaStyle/PianolexiaStyle/shaders/light-receiver.frag.qsb"

    ShaderEffectSource {
        id: maskTexture

        anchors.fill: parent
        visible: false
        sourceItem: receiver.source
    }
}

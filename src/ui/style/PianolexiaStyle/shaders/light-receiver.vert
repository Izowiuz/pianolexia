#version 440
layout(location = 0) in vec4 qt_Vertex;
layout(location = 1) in vec2 qt_MultiTexCoord0;
layout(location = 0) out vec2 coord;
layout(location = 1) out vec2 windowCoord;
layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    // Intensity of my light.
    float intensity;
    // Its color!
    vec4 lightColor;
    // What is and is not considered a mask.
    float maskThreshold;
};

void main() {
    coord = qt_MultiTexCoord0;
    gl_Position = qt_Matrix * qt_Vertex;
    vec2 screen = gl_Position.xy / gl_Position.w;
    windowCoord = vec2(screen.x * 0.5 + 0.5, 0.5 - screen.y * 0.5);
}
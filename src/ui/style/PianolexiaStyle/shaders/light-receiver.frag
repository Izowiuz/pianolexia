#version 440
layout(location = 0) in vec2 coord;
layout(location = 0) out vec4 fragColor;
layout(location = 1) in vec2 windowCoord;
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
layout(binding = 1) uniform sampler2D lightField;
layout(binding = 2) uniform sampler2D mask;

void main() {
      float shape = smoothstep(0.0, maskThreshold, texture(mask, coord).a);
      float lit = texture(lightField, windowCoord).a;
      fragColor = lightColor * (lit * intensity * shape) * qt_Opacity;
}
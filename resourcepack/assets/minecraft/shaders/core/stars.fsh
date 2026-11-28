#version 330
#extension GL_ARB_separate_shader_objects : require

// vanilla stars have no Fog block and can't follow the vlib camera,
// the stars are drawn in sky.fsh instead

layout(location = 0) out vec4 fragColor;

void main() {
    discard;
}

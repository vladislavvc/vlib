#ifndef MINECRAFT_DYNAMIC_TRANSFORMS_GLSL
#define MINECRAFT_DYNAMIC_TRANSFORMS_GLSL

// same block as vanilla, the matrix just gets renamed so the view lock can sit in front of it
layout(std140) uniform DynamicTransforms {
    mat4 VlibRawModelViewMat;
    mat4 TextureMat;
    vec4 ColorModulator;
    vec3 ModelOffset;
};

#include <vlib:view_lock.glsl>
#define ModelViewMat vlib_view_lock(VlibRawModelViewMat)

#endif

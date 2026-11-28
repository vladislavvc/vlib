#ifndef MINECRAFT_TERRAINGLOBLAS_GLSL
#define MINECRAFT_TERRAINGLOBALS_GLSL

// same as dynamictransforms.glsl, terrain has its own copy of the view matrix
layout(std140) uniform TerrainUniform {
    mat4 VlibRawModelViewMat;
    ivec2 TextureSize;
};

#include <vlib:view_lock.glsl>
#define ModelViewMat vlib_view_lock(VlibRawModelViewMat)

#endif

#version 330
#extension GL_ARB_separate_shader_objects : require

#ifdef AFFECTED_BY_FOG_AND_LIGHT
#include <minecraft:fog.glsl>
#include <minecraft:sample_lightmap.glsl>
#endif

#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in vec2 UV0;
#ifdef AFFECTED_BY_FOG_AND_LIGHT
layout(location = 3) in ivec2 UV2;
#endif

#ifdef AFFECTED_BY_FOG_AND_LIGHT
uniform sampler2D Sampler2;
layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
#endif

layout(location = 2) out vec4 vertexColor;
layout(location = 3) out vec2 texCoord0;

void main() {
    mat4 modelView = ModelViewMat;
    vec4 color = Color;
#ifndef AFFECTED_BY_FOG_AND_LIGHT
    // vlib: GUI and see-through text have no Fog block, so no vlib data reaches them. A see-through
    // display the datapack marked for the view lock (text opacity 253, see vlib:view/see_through/add)
    // is drawn from the lock direction like the world. The GUI (orthographic projection) never is
    if (ProjMat[3][3] < 0.5 && abs(Color.a * 255.0 - 253.0) < 0.5) {
        modelView = vlib_lock_matrix(VlibRawModelViewMat);
        color.a = 1.0;
    }
#endif
    gl_Position = ProjMat * modelView * vec4(Position, 1.0);

#ifdef AFFECTED_BY_FOG_AND_LIGHT
    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    vertexColor = color * sample_lightmap(Sampler2, UV2);
#else
    vertexColor = color;
#endif
    texCoord0 = UV0;
}

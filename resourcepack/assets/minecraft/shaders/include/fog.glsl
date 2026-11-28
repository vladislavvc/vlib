#ifndef MINECRAFT_FOG_GLSL
#define MINECRAFT_FOG_GLSL

layout(std140) uniform Fog {
    vec4 FogColor;
    float FogEnvironmentalStart;
    float FogEnvironmentalEnd;
    float FogRenderDistanceStart;
    float FogRenderDistanceEnd;
    float FogSkyEnd;
    float FogCloudsEnd;
};

#define FOG_GLSL_INCLUDED

#include <vlib:channels.glsl>

// vlib keeps its data in the environmental, sky and cloud fog distances
// so before any fog math the vanilla values go back in
void vlib_sanitize_fog(inout float fogStart, inout float fogEnd) {
    if (vlib_air()) {
        bool nether = vlib_dimension() == 1;
        if (fogStart == FogEnvironmentalStart) {
            fogStart = nether ? 10.0 : 0.0;
        }
        if (fogEnd == FogEnvironmentalEnd) {
            fogEnd = nether ? 96.0 : 1024.0;
        } else if (fogEnd == FogCloudsEnd) {
            fogEnd = 2048.0;
        } else if (fogEnd == FogSkyEnd) {
            fogEnd = FogRenderDistanceEnd;
        }
    } else if (vlib_water()) {
        if (fogStart == FogEnvironmentalStart && vlib_water_fov_band()) {
            fogStart = -8.0;
        }
        if (fogEnd == FogEnvironmentalEnd && vlib_water_roll_band()) {
            fogEnd = 96.0;
        }
    }
}

float linear_fog_value(float vertexDistance, float fogStart, float fogEnd) {
    vlib_sanitize_fog(fogStart, fogEnd);
    if (vertexDistance <= fogStart) {
        return 0.0;
    } else if (vertexDistance >= fogEnd) {
        return 1.0;
    }

    return (vertexDistance - fogStart) / max(fogEnd - fogStart, 0.0001);
}

float total_fog_value(float sphericalVertexDistance, float cylindricalVertexDistance, float environmentalStart, float environmantalEnd, float renderDistanceStart, float renderDistanceEnd) {
    return max(linear_fog_value(sphericalVertexDistance, environmentalStart, environmantalEnd), linear_fog_value(cylindricalVertexDistance, renderDistanceStart, renderDistanceEnd));
}

vec4 apply_fog(vec4 inColor, float sphericalVertexDistance, float cylindricalVertexDistance, float environmentalStart, float environmantalEnd, float renderDistanceStart, float renderDistanceEnd, vec4 fogColor) {
    float fogValue = total_fog_value(sphericalVertexDistance, cylindricalVertexDistance, environmentalStart, environmantalEnd, renderDistanceStart, renderDistanceEnd);
    return vec4(mix(inColor.rgb, fogColor.rgb, fogValue * fogColor.a), inColor.a);
}

float fog_spherical_distance(vec3 pos) {
    return length(pos);
}

float fog_cylindrical_distance(vec3 pos) {
    float distXZ = length(pos.xz);
    float distY = abs(pos.y);
    return max(distXZ, distY);
}

#endif

#include <vlib:projection_adjust.glsl>

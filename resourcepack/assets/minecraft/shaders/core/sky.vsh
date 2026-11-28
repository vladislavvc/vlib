#version 330
#extension GL_ARB_separate_shader_objects : require

// vanilla draws the sun, moon, stars and sunset fan in pipelines without the Fog block,
// so they never see the vlib FOV and roll and slide off as soon as the camera rolls
// instead I turn the top sky disc into a full screen pass and draw all of that in sky.fsh,
// with a view ray built from the same ProjMat the world uses

#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>

layout(location = 0) in vec3 Position;

layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
layout(location = 2) out vec3 localSkyRay;
layout(location = 3) out float upperSky;
layout(location = 4) flat out vec4 orbitAndTime;
layout(location = 5) flat out float moonPhase;
layout(location = 6) flat out float nightBrightness;
layout(location = 7) flat out vec2 starCosSin;

const float PI = 3.141592653589793;

float cubic01(float t, float p1, float p2) {
    float a = 1.0 - t;
    return 3.0 * a * a * t * p1 + 3.0 * a * t * t * p2 + t * t * t;
}

// the sun angle in vanilla isn't linear in time, it follows this bezier
float vanillaEase(float x) {
    float lo = 0.0;
    float hi = 1.0;
    for (int i = 0; i < 18; ++i) {
        float mid = (lo + hi) * 0.5;
        if (cubic01(mid, 0.362, 0.638) < x) lo = mid;
        else hi = mid;
    }
    return cubic01((lo + hi) * 0.5, 0.241, 0.759);
}

void main() {
    bool topSky = Position.y > 0.0;
    vec3 skyPosition = Position;
    if (topSky) {
        skyPosition.y -= 0.125 * length(Position.xz);
    }
    sphericalVertexDistance = fog_spherical_distance(skyPosition);
    cylindricalVertexDistance = fog_cylindrical_distance(skyPosition);
    localSkyRay = skyPosition;
    upperSky = topSky ? 1.0 : 0.0;

    // time of day comes from the overworld marker, see vlib:channels.glsl
    // no marker (nether, end, under water, no datapack) means the plain vanilla sky
    float skyDays = vlib_sky_days();
    bool haveClock = skyDays >= 0.0;
    if (topSky && haveClock) {
        vec2 ndc = skyPosition.xz * (1.0 / 128.0);
        mat4 clipToSky = inverse(ProjMat * ModelViewMat);
        vec4 nearPoint = clipToSky * vec4(ndc, -0.5, 1.0);
        vec4 farPoint = clipToSky * vec4(ndc, 0.5, 1.0);
        localSkyRay = farPoint.xyz / farPoint.w - nearPoint.xyz / nearPoint.w;
        gl_Position = vec4(ndc, 0.9999, 1.0);
    } else {
        gl_Position = ProjMat * ModelViewMat * vec4(skyPosition, 1.0);
    }

    if (haveClock) {
        float dayIndex = floor(skyDays + 0.00001);
        float dayTicks = fract(skyDays) * 24000.0;
        float orbit = 2.0 * PI * vanillaEase(fract((dayTicks - 6000.0) / 24000.0));
        orbitAndTime = vec4(cos(orbit), sin(orbit), dayTicks, 1.0);
        moonPhase = mod(dayIndex, 8.0);
        nightBrightness = 1.0 - smoothstep(-0.30, -0.09, cos(orbit));

        // stars get an extra 45 degrees a day on top of the sun, so the moon moves across them
        // one step per phase and the nights don't all look the same
        float starOrbit = orbit + (2.0 * PI / 8.0) * skyDays;
        starCosSin = vec2(cos(starOrbit), sin(starOrbit));
    } else {
        orbitAndTime = vec4(1.0, 0.0, 0.0, 0.0);
        moonPhase = 0.0;
        nightBrightness = 0.0;
        starCosSin = vec2(1.0, 0.0);
    }
}

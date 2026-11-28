#version 330
#extension GL_ARB_separate_shader_objects : require

// sky gradient, stars, sun, moon and sunset glow, all in one pass (sky.vsh explains why)
// the vanilla sun and moon textures are empty in this pack, stars.fsh just discards
// and the datapack mutes sunrise_sunset_color in the overworld

#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>

layout(location = 0) in float sphericalVertexDistance;
layout(location = 1) in float cylindricalVertexDistance;
layout(location = 2) in vec3 localSkyRay;
layout(location = 3) in float upperSky;
layout(location = 4) flat in vec4 orbitAndTime;
layout(location = 5) flat in float moonPhase;
layout(location = 6) flat in float nightBrightness;
layout(location = 7) flat in vec2 starCosSin;

layout(location = 0) out vec4 fragColor;

const float PI = 3.141592653589793;

// set to 0 for a sky without stars
#define VLIB_SKY_STARS 1

// half sizes as seen from the center, roughly the vanilla 30 and 20 pixel quads
const float SUN_HALF_SIZE = 0.0755;
const float MOON_HALF_SIZE = 0.0715;

float hash12(vec2 p) {
    vec3 p3 = fract(vec3(p.x, p.y, p.x) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

// flat coordinates on the disk of a sun or moon, the sun path goes around the Z axis like in vanilla
vec2 celestialUV(vec3 lookDir, vec3 objectDir) {
    float ahead = max(dot(lookDir, objectDir), 0.00001);
    vec3 verticalOnDisk = normalize(cross(objectDir, vec3(0.0, 0.0, 1.0)));
    return vec2(dot(lookDir, vec3(0.0, 0.0, 1.0)), dot(lookDir, verticalOnDisk)) / ahead;
}

float squareSprite(vec2 uv, float extent) {
    vec2 aa = max(fwidth(uv), vec2(0.0002));
    vec2 m = 1.0 - smoothstep(vec2(extent) - aa, vec2(extent) + aa, abs(uv));
    return m.x * m.y;
}

// stars live on a cube around the camera, one random star in some of the cells on each face
vec3 coloredStars(vec3 direction, float dayTicks, float visibility) {
    if (visibility < 0.0001) return vec3(0.0);

    vec3 a = abs(direction);
    vec2 uv;
    float face;
    if (a.x >= a.y && a.x >= a.z) {
        uv = direction.zy / max(a.x, 0.00001);
        face = direction.x > 0.0 ? 0.0 : 1.0;
    } else if (a.y >= a.z) {
        uv = direction.xz / max(a.y, 0.00001);
        face = direction.y > 0.0 ? 2.0 : 3.0;
    } else {
        uv = direction.xy / max(a.z, 0.00001);
        face = direction.z > 0.0 ? 4.0 : 5.0;
    }

    vec2 grid = uv * 116.0;
    vec2 cell = floor(grid);
    vec2 key = cell + vec2(face * 171.0, face * 93.0);
    float seed = hash12(key);
    if (seed < 0.975) return vec3(0.0);

    vec2 center = vec2(hash12(key + 17.1), hash12(key + 43.7)) * 0.70 + 0.15;
    vec2 d = fract(grid) - center;
    float radius = length(d);
    float aa = max(fwidth(radius), 0.004);
    float grade = (seed - 0.975) / 0.025;
    float coreRadius = mix(0.067, 0.173, grade * grade);
    float core = 1.0 - smoothstep(coreRadius - aa, coreRadius + aa, radius);

    // the few brightest ones get a soft halo, a small cross and twinkle a bit
    float exceptional = smoothstep(0.83, 0.97, grade);
    float halo = (1.0 - smoothstep(0.09, 0.38, radius)) * 0.12 * exceptional;
    float spark = 0.0;
    if (exceptional > 0.6) {
        float h = (1.0 - smoothstep(0.018, 0.065, abs(d.x))) * (1.0 - smoothstep(0.10, 0.38, abs(d.y)));
        float v = (1.0 - smoothstep(0.018, 0.065, abs(d.y))) * (1.0 - smoothstep(0.10, 0.38, abs(d.x)));
        spark = max(h, v) * 0.21 * exceptional;
    }

    float hue = hash12(key + 89.3);
    vec3 warm = vec3(1.0, 0.88, 0.73);
    vec3 cool = vec3(0.79, 0.87, 1.0);
    vec3 tint = mix(warm, cool, smoothstep(0.18, 0.88, hue));
    float flicker = 1.0;
    if (exceptional > 0.6) {
        flicker -= 0.09 * exceptional * (0.5 + 0.5 * sin(dayTicks * 0.012 + hue * 22.0));
    }
    float brightness = mix(0.35, 0.95, grade) * flicker;
    return tint * (core * brightness + halo + spark) * visibility;
}

// 16x16 pixel moon with craters and the 8 vanilla phases
vec4 pixelMoon(vec2 uv, float phase) {
    vec2 raw = uv / MOON_HALF_SIZE;
    float r = length(raw);
    if (r > 1.31) return vec4(0.0);

    vec2 p = floor(raw * 16.0 + 0.5) / 16.0;
    float rp = length(p);
    float silhouette = 1.0 - smoothstep(0.95, 1.06, rp);
    float halo = 1.0 - smoothstep(0.99, 1.31, r);
    if (silhouette < 0.001) {
        return vec4(vec3(0.30, 0.43, 0.67), halo * 0.045);
    }

    float terminator = cos(phase * (PI / 4.0)) * sqrt(max(0.0, 1.0 - p.y * p.y));
    float lit = phase < 4.0 ? 1.0 - step(terminator, p.x) : step(-terminator, p.x);

    float c1 = 1.0 - smoothstep(0.14, 0.25, length((p - vec2(-0.31, 0.29)) * vec2(1.10, 1.0)));
    float c2 = 1.0 - smoothstep(0.16, 0.27, length((p - vec2(0.26, -0.18)) * vec2(0.90, 1.1)));
    float c3 = 1.0 - smoothstep(0.09, 0.18, length((p - vec2(-0.12, -0.48)) * vec2(1.0, 0.80)));
    float c4 = 1.0 - smoothstep(0.08, 0.16, length((p - vec2(0.39, 0.48)) * vec2(1.1, 1.0)));
    float grain = hash12(floor(p * 32.0) + vec2(27.0, 51.0));
    float shading = clamp(0.90 - 0.19 * c1 - 0.17 * c2 - 0.13 * c3 - 0.10 * c4 + (grain - 0.5) * 0.10, 0.59, 1.0);
    vec3 lightRock = vec3(0.86, 0.90, 0.99) * shading;
    vec3 shadowRock = vec3(0.13, 0.17, 0.26) * shading;
    return vec4(mix(shadowRock, lightRock, lit), silhouette);
}

void main() {
    bool clockAvailable = orbitAndTime.w > 0.5;
    // FogSkyEnd holds vlib data in the air, so the sky fades by render distance instead
    float skyFogEnd = clockAvailable ? min(512.0, max(64.0, FogRenderDistanceEnd)) : FogSkyEnd;
    vec4 background = apply_fog(ColorModulator, sphericalVertexDistance, cylindricalVertexDistance,
        0.0, skyFogEnd, skyFogEnd, skyFogEnd, FogColor);
    fragColor = background;
    if (!clockAvailable || upperSky < 0.5) {
        return;
    }

    vec3 dir = normalize(localSkyRay);
    vec3 sunDir = vec3(-orbitAndTime.y, orbitAndTime.x, 0.0);
    vec3 moonDir = -sunDir;

    // one smooth gradient across the horizon, the full screen pass has no mesh distances to fade with
    float skyAmount = smoothstep(-0.24, 0.30, dir.y);
    vec3 result = mix(FogColor.rgb, ColorModulator.rgb, skyAmount);
    float horizonVisibility = smoothstep(-0.015, 0.015, dir.y);

#if VLIB_SKY_STARS
    if (dir.y > 0.0 && nightBrightness > 0.0001) {
        float sco = starCosSin.x;
        float ssi = starCosSin.y;
        vec3 starsDirection = vec3(dir.x * sco + dir.y * ssi, -dir.x * ssi + dir.y * sco, dir.z);
        result += coloredStars(starsDirection, orbitAndTime.z, nightBrightness) * 0.89;
    }
#endif

    if (dot(dir, sunDir) > 0.93) {
        vec2 suv = celestialUV(dir, sunDir);
        if (max(abs(suv.x), abs(suv.y)) < 0.24) {
            // orange near the horizon, white higher up
            float dayWhite = smoothstep(0.04, 0.42, sunDir.y);
            vec3 solarColor = mix(vec3(1.0, 0.69, 0.39), vec3(1.0), dayWhite);
            vec3 glowTint = mix(vec3(1.0, 0.72, 0.42), vec3(0.92, 0.96, 1.0), dayWhite);
            float core = squareSprite(suv, SUN_HALF_SIZE);
            float aura = 1.0 - smoothstep(0.087, 0.215, length(suv));
            result = mix(result, glowTint, 0.075 * aura * horizonVisibility);
            result = mix(result, solarColor, core * horizonVisibility);
        }
    }

    if (dot(dir, moonDir) > 0.975) {
        vec2 muv = celestialUV(dir, moonDir);
        if (max(abs(muv.x), abs(muv.y)) < 0.11) {
            vec4 moon = pixelMoon(muv, moonPhase);
            result = mix(result, moon.rgb, moon.a * horizonVisibility);
        }
    }

    // made a separate sunrise/sunset glow here, the vanilla fan can't follow the roll
    // so it uses the same world space ray as the sun and stars
    float horizonBand = exp(-pow(dir.y / 0.22, 2.0));
    float twilight = 1.0 - smoothstep(0.04, 0.34, abs(sunDir.y));
    float towardSun = max(0.0, dot(normalize(vec3(dir.x, 0.0, dir.z) + vec3(0.000001)),
                                   normalize(vec3(sunDir.x, 0.0, sunDir.z) + vec3(0.000001))));
    float warmAmount = twilight * horizonBand * (0.07 + 0.73 * pow(towardSun, 4.0));
    result = mix(result, vec3(1.0, 0.41, 0.29), clamp(warmAmount, 0.0, 0.72));

    fragColor = vec4(clamp(result, vec3(0.0), vec3(1.0)), background.a);
}

// View lock, for menus with a cursor
// The head still turns with the mouse and the datapack turns it back every tick, reading the difference
// as cursor movement. While the lock is on, the world is drawn from the direction the datapack sent
// (vlib:view/lock, see channels.glsl) instead of the real head, so the picture doesn't move at all
// Only shaders with the Fog block get locked: the world, and the sun, moon and stars from sky.fsh
// The GUI never has the vlib air fog, so it stays put
#ifndef VLIB_VIEW_LOCK
#define VLIB_VIEW_LOCK

#ifdef FOG_GLSL_INCLUDED
// camera rotation looking along yaw / pitch in degrees (yaw 0 looks to +Z, yaw 90 to -X, positive pitch looks down)
mat3 vlib_look(vec2 a) {
    float y = radians(a.x);
    float p = radians(a.y);
    vec3 f = vec3(-sin(y) * cos(p), -sin(p), cos(y) * cos(p));
    vec3 r = normalize(cross(f, vec3(0.0, 1.0, 0.0)));
    vec3 u = cross(r, f);
    return transpose(mat3(r, u, -f));
}

// yaw / pitch of a camera rotation, handy for a cursor: the real head is VlibRawModelViewMat
vec2 vlib_angles(mat4 mv) {
    vec3 f = -vec3(mv[0][2], mv[1][2], mv[2][2]);
    return vec2(degrees(atan(-f.x, f.z)), degrees(asin(clamp(-f.y, -1.0, 1.0))));
}

// Block breaking cracks (rendertype_crumbling) have no Globals block in their pipeline, they define
// VLIB_NO_GLOBALS and skip the shake
#ifndef VLIB_NO_GLOBALS
#include <minecraft:globals.glsl>

// Shake (vlib:shake/set): the head sway of players is drawn here, every frame. The datapack only sends the
// strength level, the speed and when it eases in or out, a head turned with rotate would jump 20 times a second
// GameTime runs 0..1 over 24000 ticks, so every wave makes a whole number of cycles in that time
const float VLIB_SWAY_STRENGTH[15] = float[](0.25, 0.5, 0.75, 1.0, 1.25, 1.5, 2.0, 2.5, 3.0, 4.0, 5.0, 6.0, 7.0, 8.5, 10.0);
const float VLIB_SWAY_DEGREES = 0.5;   // degrees at strength 1
const float VLIB_SWAY_EASE = 24.0;     // ticks to ease in or out

float vlib_wave(vec3 k, vec3 phase) {
    vec3 a = fract(k * GameTime);
    return dot(vec3(0.6, 0.3, 0.1), sin(6.2831853 * a + phase));
}

// x is yaw, y is pitch, in degrees
vec2 vlib_sway() {
    float code = floor(vlib_shake_code() + 0.5);
    if (code < 0.5 || vlib_hand_off()) return vec2(0.0);
    float level;
    float speed;
    float ease = 1.0;
    if (code < 60.5) {
        float c = code - 1.0;
        level = mod(c, 15.0);
        speed = floor(c / 15.0);
    } else {
        float c = code - 61.0;
        float start = mod(c, 16.0) * 4.0;
        c = floor(c / 16.0);
        level = mod(c, 15.0);
        c = floor(c / 15.0);
        speed = mod(c, 4.0);
        float e = smoothstep(0.0, VLIB_SWAY_EASE, mod(GameTime * 24000.0 - start, 64.0));
        ease = c > 3.5 ? 1.0 - e : e;
    }
    float s = exp2(speed - 1.0);   // 0.5, 1, 2, 4
    float amount = VLIB_SWAY_STRENGTH[int(level)] * VLIB_SWAY_DEGREES * ease;
    return amount * vec2(vlib_wave(floor(vec3(383.0, 619.0, 977.0) * s + 0.5), vec3(1.3, 4.1, 2.2)),
                         vlib_wave(floor(vec3(431.0, 701.0, 1103.0) * s + 0.5), vec3(0.4, 2.9, 5.3)));
}
#else
vec2 vlib_sway() {
    return vec2(0.0);
}
#endif

mat4 vlib_view_lock(mat4 mv) {
    if (!vlib_view_locked()) {
        vec2 a = radians(vlib_sway());
        if (a == vec2(0.0)) return mv;
        float cy = cos(a.x);
        float sy = sin(a.x);
        float cp = cos(a.y);
        float sp = sin(a.y);
        // in view space, yaw around the up axis and then pitch around the right axis
        mat3 yaw = mat3(cy, 0.0, -sy, 0.0, 1.0, 0.0, sy, 0.0, cy);
        mat3 pitch = mat3(1.0, 0.0, 0.0, 0.0, cp, sp, 0.0, -sp, cp);
        return mat4(pitch * yaw) * mv;
    }
    mat4 o = mat4(vlib_look(vlib_lock_angles()));
    o[3] = mv[3];
    return o;
}
#else
mat4 vlib_view_lock(mat4 mv) {
    return mv;
}
#endif

#endif

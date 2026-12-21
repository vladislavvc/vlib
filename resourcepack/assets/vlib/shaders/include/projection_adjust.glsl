// Puts the datapack FOV and roll into ProjMat
// Only kicks in when a shader has both projection.glsl and fog.glsl, a pipeline without
// the Fog block would fail to load if this touched ProjMat
#if defined(PROJECTION_GLSL_INCLUDED) && defined(FOG_GLSL_INCLUDED) && !defined(VLIB_PROJECTION_READY)
#define VLIB_PROJECTION_READY

// the first person hand gets its own projection with a fixed 70 degree FOV (x0.857 in water or lava
// when FOV effects are at 100%). The world can never hit exactly that value because the datapack gives
// everyone a tiny +0.1% walk speed modifier, so this check only ever matches the hand
bool vlib_is_hand_projection(mat4 p) {
    float p11 = abs(p[1][1]);
    return abs(p11 - 1.4281480) < 5.0e-6
        || abs(p11 - 1.7320508) < 5.0e-6;
}

mat4 vlib_projection() {
    mat4 p = ProjMat;
    // GUI, orthographic
    if (abs(p[3][3]) > 0.001) {
        return p;
    }
    // with the view locked the first person hand would follow the real head, so it isn't drawn at all
    if (vlib_view_locked() && vlib_is_hand_projection(p)) {
        return mat4(0.0);
    }
    // the hand keeps its vanilla projection, unless there's no hand at all (spectator camera)
    if (!(vlib_air() && vlib_hand_off()) && vlib_is_hand_projection(p)) {
        return p;
    }

    vec2 data = vlib_decode();
    bool hasFov = data.x > 0.0;
    bool hasRoll = abs(data.y) > 0.001;
    if (!hasFov && !hasRoll) {
        return p;
    }

    // absolute FOV, so sprinting, speed and water FOV effects don't stack on top of it
    float zoom = 1.0;
    if (hasFov) {
        float currentTanHalf = 1.0 / max(abs(p[1][1]), 0.0001);
        float targetTanHalf = tan(radians(data.x * 0.5));
        zoom = currentTanHalf / max(targetTanHalf, 0.00001);
    }

    float r = radians(data.y);
    float c = cos(r);
    float s = sin(r);
    float p00 = p[0][0] * zoom;
    float p11 = p[1][1] * zoom;
    mat4 o = p;
    o[0][0] = p00 * c;
    o[0][1] = p11 * s;
    o[1][0] = -p00 * s;
    o[1][1] = p11 * c;
    return o;
}

#define ProjMat vlib_projection()
#endif

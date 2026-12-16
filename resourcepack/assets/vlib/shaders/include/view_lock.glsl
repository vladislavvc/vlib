// View lock, for menus with a cursor
// The head still turns with the mouse and the datapack turns it back every tick, reading the difference
// as cursor movement. While the lock is on, the world is drawn from VLIB_LOCK_YAW / VLIB_LOCK_PITCH
// instead of the real head, so the picture doesn't move at all
// Only shaders with the Fog block get locked: the world, and the sun, moon and stars from sky.fsh
// The GUI never has the vlib air fog, so it stays put. See-through text has no Fog block either: the
// datapack marks locked see-through displays by their text opacity instead (core/text.vsh)
#ifndef VLIB_VIEW_LOCK
#define VLIB_VIEW_LOCK

#ifndef VLIB_LOCK_YAW
#define VLIB_LOCK_YAW 0.0
#endif
#ifndef VLIB_LOCK_PITCH
#define VLIB_LOCK_PITCH 0.0
#endif

// The view matrix looking from VLIB_LOCK_YAW / VLIB_LOCK_PITCH, with the translation of mv
mat4 vlib_lock_matrix(mat4 mv) {
    float y = radians(VLIB_LOCK_YAW);
    float p = radians(VLIB_LOCK_PITCH);
    // yaw 0 looks to +Z, yaw 90 to -X, positive pitch looks down
    vec3 f = vec3(-sin(y) * cos(p), -sin(p), cos(y) * cos(p));
    vec3 r = normalize(cross(f, vec3(0.0, 1.0, 0.0)));
    vec3 u = cross(r, f);
    mat4 o = mat4(transpose(mat3(r, u, -f)));
    o[3] = mv[3];
    return o;
}

#ifdef FOG_GLSL_INCLUDED
mat4 vlib_view_lock(mat4 mv) {
    return vlib_view_locked() ? vlib_lock_matrix(mv) : mv;
}
#else
mat4 vlib_view_lock(mat4 mv) {
    return mv;
}
#endif

#endif

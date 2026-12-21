// Reads what the vlib datapack writes into the Fog block
// Needs the Fog block to be declared first
//
// In the air Y = FogEnvironmentalEnd is a shared denominator (1e-7 normally, x1.2e6 after a snap, one clock for every field)
// and every other field is read as a ratio to it. The client blends fog between ticks, a ratio doesn't
// care, and on a snap tick the big Y switches everything at once
//   m = FogEnvironmentalStart / (Y * 1e10)  marker (rain adds -160 to the start, nothing next to that), the vlib fog is the one with m below -50000
//                                   overworld -1e5..-9e5 is the sky time (1e5 a day, 8 days), nether -5e7, end -1e8
//                                   the view lock adds -1e6 * c, c = 0..31
//   f = FogCloudsEnd / Y            FOV = 600 * f, plus 2 * a for the view lock (a = 0..63)
//                                   a datapack can also add 0.4 per weather step, see vlib_storm_coarse
//   r = FogSkyEnd / Y               roll = 2880 * (r - 0.02) - 180, r below 0.015 means roll is off
//                                   +0.2 means there is no first person hand (spectator camera)
//                                   +1 + b means the view lock is on (b = 0..15, no hand either)
// The locked direction is l = a + 64 b + 1024 c = yaw step + 256 * (pitch step + 63), steps of 1.40625 degrees
//
// Under water the client copies the end distance into sky and clouds and scales it, so there:
//   FogEnvironmentalStart  -1000 - FOV  (vanilla -8 when FOV is off)
//   FogEnvironmentalEnd    500 + roll   (vanilla 24..96 when roll is off)
//
// Powder snow, lava, blindness, darkness and boss fog overwrite everything, no data there
#ifndef VLIB_CHANNELS
#define VLIB_CHANNELS

float vlib_marker() {
    float y = FogEnvironmentalEnd;
    // the marker is sent times Y * 1e10: rain adds -160 * rain to the fog start, nothing next to that
    return y > 1.0e-10 ? FogEnvironmentalStart / (y * 1.0e10) : 0.0;
}

bool vlib_air() {
    return vlib_marker() < -50000.0;
}

float vlib_roll_full() {
    float y = FogEnvironmentalEnd;
    return (vlib_air() && y > 1.0e-10) ? FogSkyEnd / y : 0.0;
}

// whole steps of the view lock, 0 when it's off
float vlib_lock_steps() {
    return floor(vlib_roll_full() + 0.01);
}

// the roll ratio with the hand flag, without the lock steps
float vlib_roll_ratio() {
    return vlib_roll_full() - vlib_lock_steps();
}

bool vlib_view_locked() {
    float k = vlib_lock_steps();
    return k > 0.5 && k < 16.5;
}

bool vlib_hand_off() {
    float r = vlib_roll_ratio();
    return vlib_view_locked() || (r > 0.18 && r < 0.36);
}

// 0 overworld (or unknown), 1 nether, 2 end
int vlib_dimension() {
    float s = -vlib_marker();
    if (s > 9.0e7) return 2;
    if (s > 4.0e7) return 1;
    return 0;
}

float vlib_marker_digit() {
    float s = -vlib_marker();
    float base = s > 9.0e7 ? 1.0e8 : s > 4.0e7 ? 5.0e7 : 0.0;
    return floor((s - base) / 1.0e6);
}

// days since the start of the 8 day cycle, or -1 outside the overworld
float vlib_sky_days() {
    if (!vlib_air() || vlib_dimension() != 0) return -1.0;
    float s = -vlib_marker();
    s -= floor(s / 1.0e6) * 1.0e6;
    if (s < 99990.0 || s > 900010.0) return -1.0;
    return clamp((s - 100000.0) / 100000.0, 0.0, 7.99999);
}

float vlib_fov_full() {
    return (vlib_air() && FogEnvironmentalEnd > 1.0e-10) ? FogCloudsEnd / FogEnvironmentalEnd : 0.0;
}

float vlib_fov_digit() {
    return floor(vlib_fov_full() * 0.5 + 0.01);
}

float vlib_raw_fov_ratio() {
    return vlib_fov_full() - 2.0 * vlib_fov_digit();
}

// the locked direction in degrees, x yaw and y pitch (yaw 0 looks to +Z, positive pitch looks down)
vec2 vlib_lock_angles() {
    float l = vlib_fov_digit() + 64.0 * (vlib_lock_steps() - 1.0) + 1024.0 * vlib_marker_digit();
    float p = floor(l / 256.0 + 0.001);
    return vec2((l - 256.0 * p) * 1.40625, (p - 63.0) * 1.40625);
}

// shake head sway parameters (see vlib_sway in view_lock.glsl): the lock digits while the lock is off, 0 is none
float vlib_shake_code() {
    if (!vlib_air() || vlib_view_locked()) return 0.0;
    return vlib_fov_digit() + 64.0 * vlib_marker_digit();
}

// a datapack can add 0.4 per weather step to the FOV ratio, this takes it off again
float vlib_storm_coarse() {
    return clamp(floor(vlib_raw_fov_ratio() / 0.4 + 0.01), 0.0, 4.0);
}

bool vlib_water_like() {
    return abs(FogSkyEnd - FogEnvironmentalEnd) < 0.001 && abs(FogCloudsEnd - FogEnvironmentalEnd) < 0.001;
}

bool vlib_water_fov_band() {
    return FogEnvironmentalStart <= -1000.5 && FogEnvironmentalStart >= -1180.5;
}

bool vlib_water() {
    return vlib_water_like() && (vlib_water_fov_band() || abs(FogEnvironmentalStart + 8.0) < 0.001);
}

bool vlib_water_roll_band() {
    return FogEnvironmentalEnd >= 250.0 && FogEnvironmentalEnd <= 800.0;
}

// x is the FOV in degrees or -1 when it's off, y is the roll in degrees
vec2 vlib_decode() {
    float fov = -1.0;
    float roll = 0.0;
    if (vlib_air()) {
        float y = FogEnvironmentalEnd;
        if (y > 1.0e-10) {
            float vf = vlib_raw_fov_ratio() - 0.4 * vlib_storm_coarse();
            if (vf > 0.0012 && vf < 0.31) fov = clamp(vf * 600.0, 1.0, 179.9);
            float vr = vlib_roll_ratio();
            if (vr > 0.18) vr -= 0.2;
            if (vr > 0.015 && vr < 0.15) roll = clamp((vr - 0.02) * 2880.0 - 180.0, -180.0, 180.0);
        }
    } else if (vlib_water()) {
        if (vlib_water_fov_band()) fov = clamp(-(FogEnvironmentalStart + 1000.0), 1.0, 179.9);
        if (vlib_water_roll_band()) roll = clamp(FogEnvironmentalEnd - 500.0, -180.0, 180.0);
    }
    return vec2(fov, roll);
}

#endif

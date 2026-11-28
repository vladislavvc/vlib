// Reads what the vlib datapack writes into the Fog block
// Needs the Fog block to be declared first
//
// In the air (the vlib fog is the one with FogEnvironmentalStart below -50000):
//   FogEnvironmentalStart  dimension marker, -1e5..-9e5 overworld, -2e6 nether, -3e6 end
//   FogEnvironmentalEnd    Y, a shared denominator (0.0001 normally, 90 for one tick on a snap)
//   FogCloudsEnd           X_F, FOV = 600 * X_F / Y
//   FogSkyEnd              X_R, r = X_R / Y, roll = 2880 * (r - 0.02) - 180, r below 0.015 means roll is off
//                          +0.2 on top of r means there is no first person hand (spectator camera)
//                          +0.6 means the view lock is on (no hand either)
// Both are ratios, so the client blending fog between ticks doesn't smear the values
//
// Under water the client copies the end distance into sky and clouds and scales it, so there:
//   FogEnvironmentalStart  -1000 - FOV  (vanilla -8 when FOV is off)
//   FogEnvironmentalEnd    500 + roll   (vanilla 24..96 when roll is off)
//
// Powder snow, lava, blindness, darkness and boss fog overwrite everything, no data there
#ifndef VLIB_CHANNELS
#define VLIB_CHANNELS

bool vlib_air() {
    return FogEnvironmentalStart < -50000.0;
}

float vlib_roll_ratio() {
    float y = FogEnvironmentalEnd;
    return (vlib_air() && y > 1.0e-6) ? FogSkyEnd / y : 0.0;
}

bool vlib_hand_off() {
    float r = vlib_roll_ratio();
    return (r > 0.18 && r < 0.36) || (r > 0.58 && r < 0.76);
}

bool vlib_view_locked() {
    float r = vlib_roll_ratio();
    return r > 0.58 && r < 0.76;
}

// 0 overworld (or unknown), 1 nether, 2 end
int vlib_dimension() {
    float s = FogEnvironmentalStart;
    if (s < -2500000.0) return 2;
    if (s < -1500000.0) return 1;
    return 0;
}

// days since the start of the 8 day cycle, or -1 outside the overworld marker
// the marker timeline runs from -1e5 to -9e5 over 192000 ticks, so 1e5 is one day
float vlib_sky_days() {
    float s = FogEnvironmentalStart;
    if (s > -99990.0 || s < -900010.0) return -1.0;
    return clamp((-s - 100000.0) / 100000.0, 0.0, 7.99999);
}

float vlib_raw_fov_ratio() {
    return (vlib_air() && FogEnvironmentalEnd > 1.0e-6) ? FogCloudsEnd / FogEnvironmentalEnd : 0.0;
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
        if (y > 1.0e-6) {
            float vf = vlib_raw_fov_ratio() - 0.4 * vlib_storm_coarse();
            if (vf > 0.0012 && vf < 0.31) fov = clamp(vf * 600.0, 1.0, 179.9);
            float vr = FogSkyEnd / y;
            if (vr > 0.58) vr -= 0.6;
            else if (vr > 0.18) vr -= 0.2;
            if (vr > 0.015 && vr < 0.15) roll = clamp((vr - 0.02) * 2880.0 - 180.0, -180.0, 180.0);
        }
    } else if (vlib_water()) {
        if (vlib_water_fov_band()) fov = clamp(-(FogEnvironmentalStart + 1000.0), 1.0, 179.9);
        if (vlib_water_roll_band()) roll = clamp(FogEnvironmentalEnd - 500.0, -180.0, 180.0);
    }
    return vec2(fov, roll);
}

#endif

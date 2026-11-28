execute if score #roll_abs_v vlibfov <= #roll_acceleration vlibfov run return run scoreboard players operation #roll_velocity vlibfov = #roll_dir vlibfov
scoreboard players operation #roll_dv vlibfov = #roll_acceleration vlibfov
scoreboard players operation #roll_dv vlibfov *= #roll_dir vlibfov
scoreboard players operation #roll_velocity vlibfov -= #roll_dv vlibfov

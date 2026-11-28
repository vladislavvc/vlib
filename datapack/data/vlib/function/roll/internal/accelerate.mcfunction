scoreboard players operation #roll_dv vlibfov = #roll_acceleration vlibfov
scoreboard players operation #roll_dv vlibfov *= #roll_dir vlibfov
scoreboard players operation #roll_velocity vlibfov += #roll_dv vlibfov
scoreboard players operation #roll_max_v vlibfov = #roll_speed vlibfov
scoreboard players operation #roll_max_v vlibfov *= #roll_dir vlibfov
execute if score #roll_dir vlibfov matches 1 if score #roll_velocity vlibfov > #roll_max_v vlibfov run scoreboard players operation #roll_velocity vlibfov = #roll_max_v vlibfov
execute if score #roll_dir vlibfov matches -1 if score #roll_velocity vlibfov < #roll_max_v vlibfov run scoreboard players operation #roll_velocity vlibfov = #roll_max_v vlibfov

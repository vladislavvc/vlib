scoreboard players set #roll_dir vlibfov 1
execute if score #roll_diff vlibfov matches ..-1 run scoreboard players set #roll_dir vlibfov -1
scoreboard players operation #roll_dist vlibfov = #roll_diff vlibfov
execute if score #roll_dist vlibfov matches ..-1 run scoreboard players operation #roll_dist vlibfov *= #minus_one vlibfov
scoreboard players operation #roll_abs_v vlibfov = #roll_velocity vlibfov
execute if score #roll_abs_v vlibfov matches ..-1 run scoreboard players operation #roll_abs_v vlibfov *= #minus_one vlibfov

scoreboard players operation #roll_num vlibfov = #roll_abs_v vlibfov
scoreboard players operation #roll_num vlibfov += #roll_acceleration vlibfov
scoreboard players operation #roll_num vlibfov *= #roll_abs_v vlibfov
scoreboard players operation #roll_den vlibfov = #roll_acceleration vlibfov
scoreboard players operation #roll_den vlibfov *= #two vlibfov
scoreboard players operation #roll_stop_dist vlibfov = #roll_num vlibfov
scoreboard players operation #roll_stop_dist vlibfov /= #roll_den vlibfov

scoreboard players set #roll_wrong_dir vlibfov 0
execute if score #roll_velocity vlibfov matches 1.. if score #roll_dir vlibfov matches -1 run scoreboard players set #roll_wrong_dir vlibfov 1
execute if score #roll_velocity vlibfov matches ..-1 if score #roll_dir vlibfov matches 1 run scoreboard players set #roll_wrong_dir vlibfov 1
execute if score #roll_wrong_dir vlibfov matches 1 run scoreboard players operation #roll_dv vlibfov = #roll_acceleration vlibfov
execute if score #roll_wrong_dir vlibfov matches 1 run scoreboard players operation #roll_dv vlibfov *= #roll_dir vlibfov
execute if score #roll_wrong_dir vlibfov matches 1 run scoreboard players operation #roll_velocity vlibfov += #roll_dv vlibfov
execute if score #roll_wrong_dir vlibfov matches 0 if score #roll_dist vlibfov <= #roll_stop_dist vlibfov run function vlib:roll/internal/brake
execute if score #roll_wrong_dir vlibfov matches 0 if score #roll_dist vlibfov > #roll_stop_dist vlibfov run function vlib:roll/internal/accelerate

scoreboard players operation #roll_abs_v vlibfov = #roll_velocity vlibfov
execute if score #roll_abs_v vlibfov matches ..-1 run scoreboard players operation #roll_abs_v vlibfov *= #minus_one vlibfov
execute if score #roll_abs_v vlibfov >= #roll_dist vlibfov run return run function vlib:roll/internal/snap_target
scoreboard players operation #roll_current vlibfov += #roll_velocity vlibfov

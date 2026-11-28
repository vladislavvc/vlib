scoreboard players set #dir vlibfov 1
execute if score #diff vlibfov matches ..-1 run scoreboard players set #dir vlibfov -1
scoreboard players operation #dist vlibfov = #diff vlibfov
execute if score #dist vlibfov matches ..-1 run scoreboard players operation #dist vlibfov *= #minus_one vlibfov
scoreboard players operation #abs_v vlibfov = #velocity vlibfov
execute if score #abs_v vlibfov matches ..-1 run scoreboard players operation #abs_v vlibfov *= #minus_one vlibfov

scoreboard players operation #num vlibfov = #abs_v vlibfov
scoreboard players operation #num vlibfov += #acceleration vlibfov
scoreboard players operation #num vlibfov *= #abs_v vlibfov
scoreboard players operation #den vlibfov = #acceleration vlibfov
scoreboard players operation #den vlibfov *= #two vlibfov
scoreboard players operation #stop_dist vlibfov = #num vlibfov
scoreboard players operation #stop_dist vlibfov /= #den vlibfov

scoreboard players set #wrong_dir vlibfov 0
execute if score #velocity vlibfov matches 1.. if score #dir vlibfov matches -1 run scoreboard players set #wrong_dir vlibfov 1
execute if score #velocity vlibfov matches ..-1 if score #dir vlibfov matches 1 run scoreboard players set #wrong_dir vlibfov 1
execute if score #wrong_dir vlibfov matches 1 run scoreboard players operation #dv vlibfov = #acceleration vlibfov
execute if score #wrong_dir vlibfov matches 1 run scoreboard players operation #dv vlibfov *= #dir vlibfov
execute if score #wrong_dir vlibfov matches 1 run scoreboard players operation #velocity vlibfov += #dv vlibfov
execute if score #wrong_dir vlibfov matches 0 if score #dist vlibfov <= #stop_dist vlibfov run function vlib:fov/internal/brake
execute if score #wrong_dir vlibfov matches 0 if score #dist vlibfov > #stop_dist vlibfov run function vlib:fov/internal/accelerate

scoreboard players operation #abs_v vlibfov = #velocity vlibfov
execute if score #abs_v vlibfov matches ..-1 run scoreboard players operation #abs_v vlibfov *= #minus_one vlibfov
execute if score #abs_v vlibfov >= #dist vlibfov run return run function vlib:fov/internal/snap_target
scoreboard players operation #current vlibfov += #velocity vlibfov

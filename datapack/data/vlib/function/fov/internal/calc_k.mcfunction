scoreboard players operation #a vlibfov = #wvt vlibfov
execute if score #a vlibfov matches 101.. run scoreboard players set #a vlibfov 100
scoreboard players operation #k1000 vlibfov = #a vlibfov
scoreboard players operation #k1000 vlibfov *= #six vlibfov
execute if score #wvt vlibfov matches 101.. run function vlib:fov/internal/calc_k_late
execute if score #k1000 vlibfov matches ..249 run scoreboard players set #k1000 vlibfov 250

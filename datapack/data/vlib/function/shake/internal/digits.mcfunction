scoreboard players set #shake_S vlibfov 0
execute if score #shake_ys vlibfov matches 3..4 run function vlib:shake/internal/code_steady
execute if score #shake_ys vlibfov matches 2 run function vlib:shake/internal/code_ease
execute if score #shake_ys vlibfov matches 5 run function vlib:shake/internal/code_ease
execute if score #shake_S vlibfov matches 0 run return 0
scoreboard players operation #lock_e vlibfov = #shake_S vlibfov
scoreboard players add #lock_e vlibfov 100000
scoreboard players operation #shake_t vlibfov = #shake_S vlibfov
scoreboard players operation #shake_t vlibfov %= #c64 vlibfov
scoreboard players operation #shake_t vlibfov *= #c12000 vlibfov
scoreboard players operation #F vlibfov += #shake_t vlibfov
scoreboard players operation #lock_c vlibfov = #shake_S vlibfov
scoreboard players operation #lock_c vlibfov /= #c64 vlibfov

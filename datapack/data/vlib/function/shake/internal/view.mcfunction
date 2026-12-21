execute store result score #shake_gt vlibfov run time query gametime
scoreboard players operation #shake_t vlibfov = #shake_gt vlibfov
scoreboard players operation #shake_t vlibfov %= #four vlibfov
execute if score #shake_ys vlibfov matches 1 if score #shake_t vlibfov matches 0 run function vlib:shake/internal/view_go
execute if score #shake_ys vlibfov matches 4 if score #shake_t vlibfov matches 0 run function vlib:shake/internal/view_go
execute if score #shake_ys vlibfov matches 2 run scoreboard players remove #shake_yt vlibfov 1
execute if score #shake_ys vlibfov matches 5 run scoreboard players remove #shake_yt vlibfov 1
execute if score #shake_ys vlibfov matches 2 if score #shake_yt vlibfov matches ..0 run scoreboard players set #shake_ys vlibfov 3
execute if score #shake_ys vlibfov matches 5 if score #shake_yt vlibfov matches ..0 run scoreboard players set #shake_ys vlibfov 0

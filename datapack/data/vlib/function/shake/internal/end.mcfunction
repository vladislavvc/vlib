scoreboard players set #shake_on vlibfov 0
scoreboard players set #shake_cur vlibfov 0
scoreboard players set #shake_target vlibfov 0
scoreboard players set #shake_pleft vlibfov 0
scoreboard players set #shake_or vlibfov 0
scoreboard players set #shake_wr vlibfov 0
scoreboard players set #shake_wy vlibfov 0
scoreboard players set #shake_wp vlibfov 0
scoreboard players set #shake_wx vlibfov 0
scoreboard players set #shake_wh vlibfov 0
scoreboard players set #shake_wz vlibfov 0
execute if score #roll_on vlibfov matches 0 run scoreboard players set #snap_req vlibfov 1
scoreboard players operation #shake_dy vlibfov = #shake_oy vlibfov
scoreboard players operation #shake_dy vlibfov *= #minus_one vlibfov
scoreboard players operation #shake_dp vlibfov = #shake_op vlibfov
scoreboard players operation #shake_dp vlibfov *= #minus_one vlibfov
execute store result storage vlib:shake y float 0.01 run scoreboard players get #shake_dy vlibfov
execute store result storage vlib:shake p float 0.01 run scoreboard players get #shake_dp vlibfov
execute as @a[gamemode=!spectator] rotated as @s run function vlib:shake/internal/turn with storage vlib:shake
scoreboard players set #shake_oy vlibfov 0
scoreboard players set #shake_op vlibfov 0

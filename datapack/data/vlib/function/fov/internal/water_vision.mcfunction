scoreboard players set #eye_water vlibfov 0
execute as @a[limit=1,sort=arbitrary] at @s anchored eyes positioned ^ ^ ^ if predicate vlib:eye_in_water run scoreboard players set #eye_water vlibfov 1
scoreboard players set #wv_step vlibfov 1
execute as @a[limit=1,sort=arbitrary] if entity @s[gamemode=spectator] run scoreboard players set #wv_step vlibfov 10
execute if score #eye_water vlibfov matches 1 run scoreboard players operation #wvt vlibfov += #wv_step vlibfov
execute if score #eye_water vlibfov matches 0 run scoreboard players remove #wvt vlibfov 10
execute if score #wvt vlibfov matches ..-1 run scoreboard players set #wvt vlibfov 0
execute if score #wvt vlibfov matches 601.. run scoreboard players set #wvt vlibfov 600
scoreboard players set #k1000 vlibfov 1000
execute if score #wvt vlibfov matches ..599 run function vlib:fov/internal/calc_k

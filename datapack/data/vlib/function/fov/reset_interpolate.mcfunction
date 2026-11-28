execute if score #on vlibfov matches 0 run return 0
scoreboard players operation #target vlibfov = #default vlibfov
scoreboard players set #is_resetting vlibfov 1
execute if score #current vlibfov = #target vlibfov run return run function vlib:fov/reset
scoreboard players set #active vlibfov 1

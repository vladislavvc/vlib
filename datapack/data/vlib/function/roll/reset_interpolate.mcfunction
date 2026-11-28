execute if score #roll_on vlibfov matches 0 run return 0
scoreboard players set #roll_target vlibfov 0
scoreboard players set #roll_is_resetting vlibfov 1
execute if score #roll_current vlibfov matches 0 run return run function vlib:roll/reset
scoreboard players set #roll_active vlibfov 1

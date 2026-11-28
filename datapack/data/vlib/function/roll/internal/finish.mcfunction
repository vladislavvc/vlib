scoreboard players set #roll_active vlibfov 0
scoreboard players set #roll_velocity vlibfov 0
execute if score #roll_is_resetting vlibfov matches 1 run scoreboard players set #snap_req vlibfov 1
execute if score #roll_is_resetting vlibfov matches 1 run scoreboard players set #roll_on vlibfov 0
scoreboard players set #roll_is_resetting vlibfov 0

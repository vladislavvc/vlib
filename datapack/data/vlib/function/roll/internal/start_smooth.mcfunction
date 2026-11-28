execute if score #roll_on vlibfov matches 0 run scoreboard players set #snap_req vlibfov 1
execute if score #roll_on vlibfov matches 0 run scoreboard players set #roll_current vlibfov 0
scoreboard players set #roll_on vlibfov 1
scoreboard players set #roll_is_resetting vlibfov 0
scoreboard players operation #roll_target vlibfov = #roll_requested vlibfov
execute unless score #roll_current vlibfov = #roll_target vlibfov run scoreboard players set #roll_active vlibfov 1

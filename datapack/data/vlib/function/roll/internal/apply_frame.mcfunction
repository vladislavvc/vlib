execute if score #roll_on vlibfov matches 0 run scoreboard players set #snap_req vlibfov 1
scoreboard players set #roll_active vlibfov 0
scoreboard players set #roll_velocity vlibfov 0
scoreboard players set #roll_is_resetting vlibfov 0
scoreboard players operation #roll_current vlibfov = #roll_requested vlibfov
scoreboard players operation #roll_target vlibfov = #roll_requested vlibfov
scoreboard players set #roll_on vlibfov 1

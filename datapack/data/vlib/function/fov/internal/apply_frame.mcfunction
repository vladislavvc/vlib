execute if score #on vlibfov matches 0 run scoreboard players set #snap_req vlibfov 1
scoreboard players set #active vlibfov 0
scoreboard players set #velocity vlibfov 0
scoreboard players set #is_resetting vlibfov 0
scoreboard players operation #current vlibfov = #requested vlibfov
scoreboard players operation #target vlibfov = #requested vlibfov
scoreboard players set #on vlibfov 1

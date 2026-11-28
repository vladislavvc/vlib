scoreboard players set #active vlibfov 0
scoreboard players set #velocity vlibfov 0
execute if score #is_resetting vlibfov matches 1 run scoreboard players set #snap_req vlibfov 1
execute if score #is_resetting vlibfov matches 1 run scoreboard players set #on vlibfov 0
scoreboard players set #is_resetting vlibfov 0

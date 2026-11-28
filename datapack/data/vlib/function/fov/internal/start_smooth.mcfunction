execute if score #on vlibfov matches 0 run scoreboard players set #snap_req vlibfov 1
execute if score #on vlibfov matches 0 run scoreboard players operation #current vlibfov = #default vlibfov
scoreboard players set #on vlibfov 1
scoreboard players set #is_resetting vlibfov 0
scoreboard players operation #target vlibfov = #requested vlibfov
execute unless score #current vlibfov = #target vlibfov run scoreboard players set #active vlibfov 1

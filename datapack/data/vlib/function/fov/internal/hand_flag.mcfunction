scoreboard players set #hoff vlibfov 0
execute if score #hand_mode vlibfov matches 0 if entity @a[gamemode=spectator] run scoreboard players set #hoff vlibfov 1
execute if score #hand_mode vlibfov matches 2 run scoreboard players set #hoff vlibfov 1
execute if score #vlock vlibfov matches 1 run scoreboard players set #hoff vlibfov 3

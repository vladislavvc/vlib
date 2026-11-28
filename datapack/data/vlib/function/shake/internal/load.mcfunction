scoreboard players set #shake_c100 vlibfov 100
scoreboard players set #shake_c34 vlibfov 34
scoreboard players set #shake_c8333 vlibfov 8333
scoreboard players set #shake_c1250 vlibfov 1250
execute unless score #shake_on vlibfov matches 0..1 run scoreboard players set #shake_on vlibfov 0
execute if score #shake_on vlibfov matches 1 run function vlib:shake/internal/end

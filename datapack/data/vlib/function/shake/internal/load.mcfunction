scoreboard players set #shake_c3 vlibfov 3
scoreboard players set #shake_c15 vlibfov 15
scoreboard players set #shake_c16 vlibfov 16
scoreboard players set #shake_c100 vlibfov 100
scoreboard players set #shake_c34 vlibfov 34
scoreboard players set #shake_c377 vlibfov 377
scoreboard players set #shake_c833 vlibfov 833
scoreboard players set #shake_c1250 vlibfov 1250
execute unless score #shake_on vlibfov matches 0..1 run scoreboard players set #shake_on vlibfov 0
execute unless score #shake_ys vlibfov matches 0..5 run scoreboard players set #shake_ys vlibfov 0
execute if score #shake_on vlibfov matches 1 run function vlib:shake/internal/end

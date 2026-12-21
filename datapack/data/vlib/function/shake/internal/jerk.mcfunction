execute store result storage vlib:shake y float 0.01 run scoreboard players get #shake_dy vlibfov
execute store result storage vlib:shake p float 0.01 run scoreboard players get #shake_dp vlibfov
execute unless score #vlock vlibfov matches 1 as @a[gamemode=!spectator] rotated as @s run function vlib:shake/internal/turn with storage vlib:shake

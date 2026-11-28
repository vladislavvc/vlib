scoreboard players operation #out_h vlibfov = #hoff vlibfov
scoreboard players operation #t vlibfov = #out_k vlibfov
scoreboard players operation #t vlibfov *= #c2400 vlibfov
scoreboard players operation #t vlibfov += #wf vlibfov
scoreboard players operation #t vlibfov *= #c1000 vlibfov
scoreboard players add #t vlibfov 30000000
execute store result storage vlib:fov/out fx int 1 run scoreboard players get #t vlibfov
scoreboard players operation #t vlibfov = #wr vlibfov
scoreboard players operation #t vlibfov *= #c1000 vlibfov
scoreboard players add #t vlibfov 30000000
execute store result storage vlib:fov/out rx int 1 run scoreboard players get #t vlibfov
data modify storage vlib:fov/out y set value 100
function vlib:fov/internal/write_clocks with storage vlib:fov/out

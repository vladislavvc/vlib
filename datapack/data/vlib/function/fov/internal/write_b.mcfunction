scoreboard players operation #out_h vlibfov = #hoff vlibfov
scoreboard players operation #out_m vlibfov = #storm vlibfov
scoreboard players operation #mul vlibfov = #storm vlibfov
scoreboard players add #mul vlibfov 40
scoreboard players operation #t vlibfov = #out_k vlibfov
scoreboard players operation #t vlibfov *= #c2400 vlibfov
scoreboard players operation #t vlibfov += #wf vlibfov
scoreboard players operation #t vlibfov *= #mul vlibfov
execute store result storage vlib:fov/out fx int 1 run scoreboard players get #t vlibfov
scoreboard players operation #t vlibfov = #wr vlibfov
scoreboard players operation #t vlibfov *= #mul vlibfov
execute store result storage vlib:fov/out rx int 1 run scoreboard players get #t vlibfov
execute store result storage vlib:fov/out y int 1 run scoreboard players get #storm vlibfov
execute store result storage vlib:fov/out c int 1 run scoreboard players get #wc vlibfov
execute store result storage vlib:fov/out s int 1 run scoreboard players get #sstate vlibfov
function vlib:fov/internal/write_clocks_snap with storage vlib:fov/out

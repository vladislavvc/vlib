scoreboard players operation #out_wr vlibfov = #WR vlibfov
execute store result storage vlib:fov/out wr int 1 run scoreboard players get #WR vlibfov
function vlib:fov/internal/write_water_roll with storage vlib:fov/out

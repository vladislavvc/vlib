scoreboard players operation #out_wf vlibfov = #F vlibfov
execute store result storage vlib:fov/out wf int 1 run scoreboard players get #F vlibfov
function vlib:fov/internal/write_water_fov with storage vlib:fov/out

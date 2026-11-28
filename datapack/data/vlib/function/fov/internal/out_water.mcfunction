execute unless score #F vlibfov = #out_wf vlibfov run function vlib:fov/internal/out_water_fov
scoreboard players set #WR vlibfov 0
execute if score #roll_on vlibfov matches 1 run function vlib:fov/internal/calc_water_roll
execute unless score #WR vlibfov = #out_wr vlibfov run function vlib:fov/internal/out_water_roll

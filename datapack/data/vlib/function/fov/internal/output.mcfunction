scoreboard players set #F vlibfov 0
execute if score #on vlibfov matches 1 run scoreboard players operation #F vlibfov = #current vlibfov
scoreboard players set #R vlibfov 0
execute if score #roll_on vlibfov matches 1 run scoreboard players operation #R vlibfov = #roll_current vlibfov
execute if score #roll_on vlibfov matches 1 run scoreboard players add #R vlibfov 2376
execute if score #shake_on vlibfov matches 1 run function vlib:shake/internal/roll_out
function vlib:fov/internal/out_water
execute if score #hoff vlibfov matches 1 run scoreboard players add #R vlibfov 5760
execute if score #hoff vlibfov matches 3 run scoreboard players add #R vlibfov 17280
execute unless score #hoff vlibfov = #out_h vlibfov run scoreboard players set #snap_req vlibfov 1

execute if score #snap_req vlibfov matches 1 if score #ystate vlibfov matches 1 run return run function vlib:fov/internal/out_unsnap_old
execute if score #snap_req vlibfov matches 1 run return run function vlib:fov/internal/out_snap
execute if score #ystate vlibfov matches 1 run return run function vlib:fov/internal/out_unsnap_new
execute unless score #F vlibfov = #out_f vlibfov run return run function vlib:fov/internal/out_normal
execute unless score #R vlibfov = #out_r vlibfov run return run function vlib:fov/internal/out_normal
execute unless score #storm vlibfov = #out_m vlibfov run return run function vlib:fov/internal/out_normal

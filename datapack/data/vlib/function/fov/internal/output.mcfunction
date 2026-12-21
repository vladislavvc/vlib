scoreboard players set #F vlibfov 0
execute if score #on vlibfov matches 1 run scoreboard players operation #F vlibfov = #current vlibfov
scoreboard players set #R vlibfov 0
execute if score #roll_on vlibfov matches 1 run scoreboard players operation #R vlibfov = #roll_current vlibfov
execute if score #roll_on vlibfov matches 1 run scoreboard players operation #R vlibfov *= #c10 vlibfov
execute if score #roll_on vlibfov matches 1 run scoreboard players add #R vlibfov 23760
execute if score #shake_on vlibfov matches 1 run function vlib:shake/internal/roll_out
function vlib:fov/internal/out_water
execute if score #hoff vlibfov matches 1 run scoreboard players add #R vlibfov 57600
scoreboard players set #lock_e vlibfov -1
scoreboard players set #lock_c vlibfov 0
execute if score #hoff vlibfov matches 3 run function vlib:view/internal/digits
execute if score #hoff vlibfov matches 0 unless score #shake_ys vlibfov matches 0 run function vlib:shake/internal/digits
execute unless score #hoff vlibfov = #out_h vlibfov run scoreboard players set #snap_req vlibfov 1
execute unless score #lock_e vlibfov = #out_l vlibfov run scoreboard players set #snap_req vlibfov 1

execute if score #snap_cd vlibfov matches 1.. run scoreboard players remove #snap_cd vlibfov 1
execute if score #sstate vlibfov matches 1 if score #snap_cd vlibfov matches 0 run return run function vlib:fov/internal/out_unsnap
execute if score #snap_req vlibfov matches 1 if score #snap_cd vlibfov matches 0 run return run function vlib:fov/internal/out_snap
execute if score #snap_req vlibfov matches 1 run return 0
execute unless score #F vlibfov = #out_f vlibfov run return run function vlib:fov/internal/out_normal
execute unless score #R vlibfov = #out_r vlibfov run return run function vlib:fov/internal/out_normal
execute unless score #storm vlibfov = #out_m vlibfov run return run function vlib:fov/internal/out_normal

scoreboard objectives add vlibfov dummy
scoreboard players set #two vlibfov 2
scoreboard players set #four vlibfov 4
scoreboard players set #five vlibfov 5
scoreboard players set #six vlibfov 6
scoreboard players set #c1000 vlibfov 1000
scoreboard players set #c10 vlibfov 10
scoreboard players set #c2400 vlibfov 2400
scoreboard players set #c25 vlibfov 25
scoreboard players set #storm vlibfov 0
scoreboard players set #out_m vlibfov 0
scoreboard players set #out_k vlibfov 0
scoreboard players set #c10000 vlibfov 10000
scoreboard players set #minus_one vlibfov -1
execute unless score #default vlibfov matches 10..1799 run scoreboard players set #default vlibfov 700
execute unless score #speed vlibfov matches 1..200 run scoreboard players set #speed vlibfov 15
execute unless score #acceleration vlibfov matches 1..50 run scoreboard players set #acceleration vlibfov 2
execute unless score #roll_speed vlibfov matches 1..200 run scoreboard players set #roll_speed vlibfov 20
execute unless score #roll_acceleration vlibfov matches 1..50 run scoreboard players set #roll_acceleration vlibfov 2

scoreboard players set #on vlibfov 0
scoreboard players set #active vlibfov 0
scoreboard players set #velocity vlibfov 0
scoreboard players set #is_resetting vlibfov 0
scoreboard players operation #current vlibfov = #default vlibfov
scoreboard players operation #target vlibfov = #default vlibfov

scoreboard players set #roll_on vlibfov 0
scoreboard players set #roll_active vlibfov 0
scoreboard players set #roll_velocity vlibfov 0
scoreboard players set #roll_is_resetting vlibfov 0
scoreboard players set #roll_current vlibfov 0
scoreboard players set #roll_target vlibfov 0

scoreboard players set #snap_req vlibfov 0
scoreboard players set #sstate vlibfov 0
scoreboard players set #snap_cd vlibfov 0
scoreboard players set #out_f vlibfov 0
scoreboard players set #out_r vlibfov 0
scoreboard players set #out_wf vlibfov 0
scoreboard players set #out_wr vlibfov 0
scoreboard players set #wvt vlibfov 0
scoreboard players set #k1000 vlibfov 1000
scoreboard players set #timer vlibfov 0
execute unless score #hand_mode vlibfov matches 0..2 run scoreboard players set #hand_mode vlibfov 0
scoreboard players set #out_h vlibfov -1

time of vlib:fov/fov_x pause
time of vlib:fov/roll_x pause
time of vlib:fov/denom pause
time of vlib:fov/water_fov pause
time of vlib:fov/water_roll pause
time of vlib:fov/fov_x set 0
time of vlib:fov/roll_x set 0
time of vlib:fov/denom set 0
time of vlib:fov/water_fov set 0
time of vlib:fov/water_roll set 0
time of vlib:view/lock_m pause
time of vlib:fov/snap pause
time of vlib:fov/snap set 0
time of vlib:view/lock_m set 0
function vlib:shake/internal/load
execute unless score #vlock vlibfov matches 0..1 run scoreboard players set #vlock vlibfov 0
execute unless score #lock_l vlibfov matches 0..32767 run scoreboard players set #lock_l vlibfov 16128
scoreboard players set #out_l vlibfov -2
scoreboard players set #out_c vlibfov 0
scoreboard players set #lock_step vlibfov 900
scoreboard players set #lock_yaws vlibfov 256
scoreboard players set #c16 vlibfov 16
scoreboard players set #c64 vlibfov 64
scoreboard players set #c1024 vlibfov 1024
scoreboard players set #c12000 vlibfov 12000
scoreboard players set #c288000 vlibfov 288000
execute unless data storage vlib:view yaw run data merge storage vlib:view {yaw:0.0f,pitch:0.0f}
scoreboard players set #c100 vlibfov 100

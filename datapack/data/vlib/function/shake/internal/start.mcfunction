execute if score #shake_on vlibfov matches 1 run return 0
scoreboard players set #shake_on vlibfov 1
execute unless score #shake_speed vlibfov matches 10.. run scoreboard players set #shake_speed vlibfov 100
function vlib:shake/internal/params
scoreboard players set #shake_r vlibfov 0
scoreboard players set #shake_y vlibfov 0
scoreboard players set #shake_p vlibfov 0
scoreboard players set #shake_x vlibfov 0
scoreboard players set #shake_h vlibfov 0
scoreboard players set #shake_z vlibfov 0
scoreboard players set #shake_vr vlibfov 0
scoreboard players set #shake_vy vlibfov 0
scoreboard players set #shake_vp vlibfov 0
scoreboard players set #shake_vx vlibfov 0
scoreboard players set #shake_vh vlibfov 0
scoreboard players set #shake_vz vlibfov 0
scoreboard players set #shake_jr vlibfov 0
scoreboard players set #shake_jy vlibfov 0
scoreboard players set #shake_jp vlibfov 0
scoreboard players set #shake_jx vlibfov 0
scoreboard players set #shake_jh vlibfov 0
scoreboard players set #shake_jz vlibfov 0
scoreboard players set #shake_wr vlibfov 0
scoreboard players set #shake_wy vlibfov 0
scoreboard players set #shake_wp vlibfov 0
scoreboard players set #shake_wx vlibfov 0
scoreboard players set #shake_wh vlibfov 0
scoreboard players set #shake_wz vlibfov 0
scoreboard players set #shake_fr vlibfov 0
scoreboard players set #shake_fy vlibfov 0
scoreboard players set #shake_fp vlibfov 0
scoreboard players set #shake_fx vlibfov 0
scoreboard players set #shake_fh vlibfov 0
scoreboard players set #shake_fz vlibfov 0
scoreboard players set #shake_or vlibfov 0
scoreboard players set #shake_cur vlibfov 0
scoreboard players set #shake_oy vlibfov 0
scoreboard players set #shake_op vlibfov 0
execute if score #roll_on vlibfov matches 0 run scoreboard players set #snap_req vlibfov 1

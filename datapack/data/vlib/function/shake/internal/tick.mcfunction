scoreboard players operation #shake_t vlibfov = #shake_target vlibfov
scoreboard players operation #shake_t vlibfov -= #shake_cur vlibfov
scoreboard players operation #shake_t vlibfov /= #c10 vlibfov
execute if score #shake_t vlibfov matches 0 if score #shake_cur vlibfov < #shake_target vlibfov run scoreboard players set #shake_t vlibfov 1
execute if score #shake_t vlibfov matches 0 if score #shake_cur vlibfov > #shake_target vlibfov run scoreboard players set #shake_t vlibfov -1
scoreboard players operation #shake_cur vlibfov += #shake_t vlibfov
scoreboard players set #shake_pe vlibfov 0
execute if score #shake_pleft vlibfov matches 1.. run scoreboard players operation #shake_pe vlibfov = #shake_pamp vlibfov
execute if score #shake_pleft vlibfov matches 1.. run scoreboard players operation #shake_pe vlibfov *= #shake_pleft vlibfov
execute if score #shake_pleft vlibfov matches 1.. run scoreboard players operation #shake_pe vlibfov /= #shake_plen vlibfov
execute if score #shake_pleft vlibfov matches 1.. run scoreboard players remove #shake_pleft vlibfov 1
execute store result score #shake_t vlibfov run random value -1000..1000
scoreboard players operation #shake_fr vlibfov *= #shake_c3 vlibfov
scoreboard players operation #shake_fr vlibfov += #shake_t vlibfov
scoreboard players operation #shake_fr vlibfov /= #four vlibfov
scoreboard players operation #shake_t vlibfov = #shake_fr vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_n vlibfov
scoreboard players operation #shake_t vlibfov /= #shake_c377 vlibfov
scoreboard players operation #shake_vr vlibfov *= #shake_d vlibfov
scoreboard players operation #shake_vr vlibfov /= #c1000 vlibfov
scoreboard players operation #shake_vr vlibfov += #shake_t vlibfov
scoreboard players operation #shake_t vlibfov = #shake_r vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_k vlibfov
scoreboard players operation #shake_t vlibfov /= #c1000 vlibfov
scoreboard players operation #shake_vr vlibfov -= #shake_t vlibfov
scoreboard players operation #shake_r vlibfov += #shake_vr vlibfov
execute if score #shake_pe vlibfov matches 1.. store result score #shake_t vlibfov run random value -1000..1000
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_jr vlibfov += #shake_t vlibfov
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_jr vlibfov /= #two vlibfov
scoreboard players operation #shake_wr vlibfov = #shake_r vlibfov
scoreboard players operation #shake_wr vlibfov *= #shake_cur vlibfov
scoreboard players operation #shake_t vlibfov = #shake_jr vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_pe vlibfov
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_wr vlibfov += #shake_t vlibfov
execute store result score #shake_t vlibfov run random value -1000..1000
scoreboard players operation #shake_fy vlibfov *= #shake_c3 vlibfov
scoreboard players operation #shake_fy vlibfov += #shake_t vlibfov
scoreboard players operation #shake_fy vlibfov /= #four vlibfov
scoreboard players operation #shake_t vlibfov = #shake_fy vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_n vlibfov
scoreboard players operation #shake_t vlibfov /= #shake_c377 vlibfov
scoreboard players operation #shake_vy vlibfov *= #shake_d vlibfov
scoreboard players operation #shake_vy vlibfov /= #c1000 vlibfov
scoreboard players operation #shake_vy vlibfov += #shake_t vlibfov
scoreboard players operation #shake_t vlibfov = #shake_y vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_k vlibfov
scoreboard players operation #shake_t vlibfov /= #c1000 vlibfov
scoreboard players operation #shake_vy vlibfov -= #shake_t vlibfov
scoreboard players operation #shake_y vlibfov += #shake_vy vlibfov
execute if score #shake_pe vlibfov matches 1.. store result score #shake_t vlibfov run random value -1000..1000
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_jy vlibfov += #shake_t vlibfov
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_jy vlibfov /= #two vlibfov
scoreboard players operation #shake_wy vlibfov = #shake_y vlibfov
scoreboard players operation #shake_wy vlibfov *= #shake_cur vlibfov
scoreboard players operation #shake_t vlibfov = #shake_jy vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_pe vlibfov
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_wy vlibfov += #shake_t vlibfov
execute store result score #shake_t vlibfov run random value -1000..1000
scoreboard players operation #shake_fp vlibfov *= #shake_c3 vlibfov
scoreboard players operation #shake_fp vlibfov += #shake_t vlibfov
scoreboard players operation #shake_fp vlibfov /= #four vlibfov
scoreboard players operation #shake_t vlibfov = #shake_fp vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_n vlibfov
scoreboard players operation #shake_t vlibfov /= #shake_c377 vlibfov
scoreboard players operation #shake_vp vlibfov *= #shake_d vlibfov
scoreboard players operation #shake_vp vlibfov /= #c1000 vlibfov
scoreboard players operation #shake_vp vlibfov += #shake_t vlibfov
scoreboard players operation #shake_t vlibfov = #shake_p vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_k vlibfov
scoreboard players operation #shake_t vlibfov /= #c1000 vlibfov
scoreboard players operation #shake_vp vlibfov -= #shake_t vlibfov
scoreboard players operation #shake_p vlibfov += #shake_vp vlibfov
execute if score #shake_pe vlibfov matches 1.. store result score #shake_t vlibfov run random value -1000..1000
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_jp vlibfov += #shake_t vlibfov
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_jp vlibfov /= #two vlibfov
scoreboard players operation #shake_wp vlibfov = #shake_p vlibfov
scoreboard players operation #shake_wp vlibfov *= #shake_cur vlibfov
scoreboard players operation #shake_t vlibfov = #shake_jp vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_pe vlibfov
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_wp vlibfov += #shake_t vlibfov
execute store result score #shake_t vlibfov run random value -1000..1000
scoreboard players operation #shake_fx vlibfov *= #shake_c3 vlibfov
scoreboard players operation #shake_fx vlibfov += #shake_t vlibfov
scoreboard players operation #shake_fx vlibfov /= #four vlibfov
scoreboard players operation #shake_t vlibfov = #shake_fx vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_n vlibfov
scoreboard players operation #shake_t vlibfov /= #shake_c377 vlibfov
scoreboard players operation #shake_vx vlibfov *= #shake_d vlibfov
scoreboard players operation #shake_vx vlibfov /= #c1000 vlibfov
scoreboard players operation #shake_vx vlibfov += #shake_t vlibfov
scoreboard players operation #shake_t vlibfov = #shake_x vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_k vlibfov
scoreboard players operation #shake_t vlibfov /= #c1000 vlibfov
scoreboard players operation #shake_vx vlibfov -= #shake_t vlibfov
scoreboard players operation #shake_x vlibfov += #shake_vx vlibfov
execute if score #shake_pe vlibfov matches 1.. store result score #shake_t vlibfov run random value -1000..1000
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_jx vlibfov += #shake_t vlibfov
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_jx vlibfov /= #two vlibfov
scoreboard players operation #shake_wx vlibfov = #shake_x vlibfov
scoreboard players operation #shake_wx vlibfov *= #shake_cur vlibfov
scoreboard players operation #shake_t vlibfov = #shake_jx vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_pe vlibfov
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_wx vlibfov += #shake_t vlibfov
execute store result score #shake_t vlibfov run random value -1000..1000
scoreboard players operation #shake_fh vlibfov *= #shake_c3 vlibfov
scoreboard players operation #shake_fh vlibfov += #shake_t vlibfov
scoreboard players operation #shake_fh vlibfov /= #four vlibfov
scoreboard players operation #shake_t vlibfov = #shake_fh vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_n vlibfov
scoreboard players operation #shake_t vlibfov /= #shake_c377 vlibfov
scoreboard players operation #shake_vh vlibfov *= #shake_d vlibfov
scoreboard players operation #shake_vh vlibfov /= #c1000 vlibfov
scoreboard players operation #shake_vh vlibfov += #shake_t vlibfov
scoreboard players operation #shake_t vlibfov = #shake_h vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_k vlibfov
scoreboard players operation #shake_t vlibfov /= #c1000 vlibfov
scoreboard players operation #shake_vh vlibfov -= #shake_t vlibfov
scoreboard players operation #shake_h vlibfov += #shake_vh vlibfov
execute if score #shake_pe vlibfov matches 1.. store result score #shake_t vlibfov run random value -1000..1000
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_jh vlibfov += #shake_t vlibfov
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_jh vlibfov /= #two vlibfov
scoreboard players operation #shake_wh vlibfov = #shake_h vlibfov
scoreboard players operation #shake_wh vlibfov *= #shake_cur vlibfov
scoreboard players operation #shake_t vlibfov = #shake_jh vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_pe vlibfov
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_wh vlibfov += #shake_t vlibfov
execute store result score #shake_t vlibfov run random value -1000..1000
scoreboard players operation #shake_fz vlibfov *= #shake_c3 vlibfov
scoreboard players operation #shake_fz vlibfov += #shake_t vlibfov
scoreboard players operation #shake_fz vlibfov /= #four vlibfov
scoreboard players operation #shake_t vlibfov = #shake_fz vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_n vlibfov
scoreboard players operation #shake_t vlibfov /= #shake_c377 vlibfov
scoreboard players operation #shake_vz vlibfov *= #shake_d vlibfov
scoreboard players operation #shake_vz vlibfov /= #c1000 vlibfov
scoreboard players operation #shake_vz vlibfov += #shake_t vlibfov
scoreboard players operation #shake_t vlibfov = #shake_z vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_k vlibfov
scoreboard players operation #shake_t vlibfov /= #c1000 vlibfov
scoreboard players operation #shake_vz vlibfov -= #shake_t vlibfov
scoreboard players operation #shake_z vlibfov += #shake_vz vlibfov
execute if score #shake_pe vlibfov matches 1.. store result score #shake_t vlibfov run random value -1000..1000
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_jz vlibfov += #shake_t vlibfov
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_jz vlibfov /= #two vlibfov
scoreboard players operation #shake_wz vlibfov = #shake_z vlibfov
scoreboard players operation #shake_wz vlibfov *= #shake_cur vlibfov
scoreboard players operation #shake_t vlibfov = #shake_jz vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_pe vlibfov
execute if score #shake_pe vlibfov matches 1.. run scoreboard players operation #shake_wz vlibfov += #shake_t vlibfov
scoreboard players operation #shake_or vlibfov = #shake_wr vlibfov
scoreboard players operation #shake_or vlibfov /= #shake_c833 vlibfov
scoreboard players operation #shake_t vlibfov = #shake_jy vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_pe vlibfov
scoreboard players operation #shake_t vlibfov /= #shake_c1250 vlibfov
scoreboard players operation #shake_dy vlibfov = #shake_t vlibfov
scoreboard players operation #shake_dy vlibfov -= #shake_oy vlibfov
scoreboard players operation #shake_oy vlibfov = #shake_t vlibfov
scoreboard players operation #shake_t vlibfov = #shake_jp vlibfov
scoreboard players operation #shake_t vlibfov *= #shake_pe vlibfov
scoreboard players operation #shake_t vlibfov /= #shake_c1250 vlibfov
scoreboard players operation #shake_dp vlibfov = #shake_t vlibfov
scoreboard players operation #shake_dp vlibfov -= #shake_op vlibfov
scoreboard players operation #shake_op vlibfov = #shake_t vlibfov
execute unless score #shake_dy vlibfov matches 0 run function vlib:shake/internal/jerk
execute if score #shake_dy vlibfov matches 0 unless score #shake_dp vlibfov matches 0 run function vlib:shake/internal/jerk
execute if score #shake_cur vlibfov matches 0 if score #shake_target vlibfov matches 0 if score #shake_pleft vlibfov matches ..0 run function vlib:shake/internal/end

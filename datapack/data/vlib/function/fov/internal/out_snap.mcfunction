scoreboard players operation #out_k vlibfov = #storm vlibfov
scoreboard players add #out_k vlibfov 5
scoreboard players operation #out_k vlibfov /= #c10 vlibfov
scoreboard players operation #wf vlibfov = #F vlibfov
scoreboard players operation #wr vlibfov = #R vlibfov
scoreboard players operation #wc vlibfov = #lock_c vlibfov
scoreboard players operation #out_f vlibfov = #F vlibfov
scoreboard players operation #out_r vlibfov = #R vlibfov
scoreboard players operation #out_c vlibfov = #lock_c vlibfov
scoreboard players operation #out_l vlibfov = #lock_e vlibfov
scoreboard players set #snap_req vlibfov 0
scoreboard players set #snap_cd vlibfov 3
scoreboard players set #sstate vlibfov 1
function vlib:fov/internal/write_b

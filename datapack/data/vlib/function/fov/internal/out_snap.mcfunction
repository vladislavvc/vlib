scoreboard players operation #out_k vlibfov = #storm vlibfov
scoreboard players add #out_k vlibfov 5
scoreboard players operation #out_k vlibfov /= #c10 vlibfov
scoreboard players operation #wf vlibfov = #F vlibfov
scoreboard players operation #wr vlibfov = #R vlibfov
scoreboard players operation #out_f vlibfov = #F vlibfov
scoreboard players operation #out_r vlibfov = #R vlibfov
scoreboard players set #snap_req vlibfov 0
scoreboard players set #ystate vlibfov 1
function vlib:fov/internal/write_b

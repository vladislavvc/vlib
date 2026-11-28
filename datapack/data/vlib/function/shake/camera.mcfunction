execute unless score #shake_on vlibfov matches 1 run return 0
execute store result storage vlib:shake cx float 0.000000600 run scoreboard players get #shake_wx vlibfov
execute store result storage vlib:shake ch float 0.000000600 run scoreboard players get #shake_wh vlibfov
execute store result storage vlib:shake cz float 0.000000600 run scoreboard players get #shake_wz vlibfov
execute store result storage vlib:shake ccy float 0.000008000 run scoreboard players get #shake_wy vlibfov
execute store result storage vlib:shake ccp float 0.000008000 run scoreboard players get #shake_wp vlibfov
function vlib:shake/internal/move with storage vlib:shake

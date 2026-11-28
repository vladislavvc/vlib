scoreboard players operation #roll_diff vlibfov = #roll_target vlibfov
scoreboard players operation #roll_diff vlibfov -= #roll_current vlibfov
execute if score #roll_diff vlibfov matches 0 run return run function vlib:roll/internal/finish
function vlib:roll/internal/advance

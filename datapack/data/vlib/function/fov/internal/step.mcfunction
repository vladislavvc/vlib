scoreboard players operation #diff vlibfov = #target vlibfov
scoreboard players operation #diff vlibfov -= #current vlibfov
execute if score #diff vlibfov matches 0 run return run function vlib:fov/internal/finish
function vlib:fov/internal/advance

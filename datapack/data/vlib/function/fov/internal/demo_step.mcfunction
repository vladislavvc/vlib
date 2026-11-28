scoreboard players operation #demo_r vlibfov = #demo_t vlibfov
scoreboard players operation #demo_r vlibfov *= #c10 vlibfov
scoreboard players remove #demo_r vlibfov 300
scoreboard players operation #demo_f vlibfov = #demo_t vlibfov
scoreboard players operation #demo_f vlibfov *= #five vlibfov
scoreboard players operation #demo_f vlibfov *= #minus_one vlibfov
scoreboard players add #demo_f vlibfov 700
execute store result storage vlib:fov/demo roll double 0.1 run scoreboard players get #demo_r vlibfov
execute store result storage vlib:fov/demo fov double 0.1 run scoreboard players get #demo_f vlibfov
execute if score #demo_t vlibfov matches 0 run function vlib:roll/set with storage vlib:fov/demo
execute if score #demo_t vlibfov matches 0 run function vlib:fov/set with storage vlib:fov/demo
execute unless score #demo_t vlibfov matches 0 run function vlib:roll/frame with storage vlib:fov/demo
execute unless score #demo_t vlibfov matches 0 run function vlib:fov/frame with storage vlib:fov/demo
scoreboard players add #demo_t vlibfov 1
execute if score #demo_t vlibfov matches ..60 run schedule function vlib:fov/internal/demo_step 1t

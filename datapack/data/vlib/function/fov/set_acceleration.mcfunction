$data modify storage vlib:fov/request accel set value $(accel)
execute store result score #requested_accel vlibfov run data get storage vlib:fov/request accel 1
execute if score #requested_accel vlibfov matches 1..50 run scoreboard players operation #acceleration vlibfov = #requested_accel vlibfov

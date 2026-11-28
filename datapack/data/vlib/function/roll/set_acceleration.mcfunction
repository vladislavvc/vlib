$data modify storage vlib:roll/request accel set value $(accel)
execute store result score #roll_requested_accel vlibfov run data get storage vlib:roll/request accel 1
execute if score #roll_requested_accel vlibfov matches 1..50 run scoreboard players operation #roll_acceleration vlibfov = #roll_requested_accel vlibfov

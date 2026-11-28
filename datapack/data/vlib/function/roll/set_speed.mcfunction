$data modify storage vlib:roll/request speed set value $(speed)
execute store result score #roll_requested_speed vlibfov run data get storage vlib:roll/request speed 1
execute if score #roll_requested_speed vlibfov matches 1..200 run scoreboard players operation #roll_speed vlibfov = #roll_requested_speed vlibfov

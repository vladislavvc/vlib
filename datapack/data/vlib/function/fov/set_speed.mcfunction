$data modify storage vlib:fov/request speed set value $(speed)
execute store result score #requested_speed vlibfov run data get storage vlib:fov/request speed 1
execute if score #requested_speed vlibfov matches 1..200 run scoreboard players operation #speed vlibfov = #requested_speed vlibfov

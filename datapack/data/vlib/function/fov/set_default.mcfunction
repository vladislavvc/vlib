$data modify storage vlib:fov/request default_fov set value $(fov)
execute store result score #requested_default vlibfov run data get storage vlib:fov/request default_fov 10
execute unless score #requested_default vlibfov matches 10..1799 run return 0
scoreboard players operation #default vlibfov = #requested_default vlibfov
execute if score #on vlibfov matches 0 run scoreboard players operation #current vlibfov = #default vlibfov
execute if score #on vlibfov matches 0 run scoreboard players operation #target vlibfov = #default vlibfov

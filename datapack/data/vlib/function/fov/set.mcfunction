$data modify storage vlib:fov/request fov set value $(fov)
execute store result score #requested vlibfov run data get storage vlib:fov/request fov 10
execute if score #requested vlibfov matches 10..1799 run function vlib:fov/internal/apply_instant

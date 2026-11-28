$data modify storage vlib:roll/request roll set value $(roll)
execute store result score #roll_requested vlibfov run data get storage vlib:roll/request roll 10
execute if score #roll_requested vlibfov matches -1800..1800 run function vlib:roll/internal/apply_instant

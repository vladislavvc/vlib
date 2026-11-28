$data modify storage vlib:shake/request pulse set value $(strength)
$data modify storage vlib:shake/request time set value $(time)
execute store result score #shake_pamp vlibfov run data get storage vlib:shake/request pulse 100
execute store result score #shake_plen vlibfov run data get storage vlib:shake/request time 1
execute if score #shake_plen vlibfov matches ..0 run scoreboard players set #shake_plen vlibfov 1
scoreboard players operation #shake_pleft vlibfov = #shake_plen vlibfov
function vlib:shake/internal/start

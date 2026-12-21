$data modify storage vlib:shake/request strength set value $(strength)
$data modify storage vlib:shake/request speed set value $(speed)
execute store result score #shake_target vlibfov run data get storage vlib:shake/request strength 100
execute store result score #shake_speed vlibfov run data get storage vlib:shake/request speed 100
execute if score #shake_target vlibfov matches ..-1 run scoreboard players set #shake_target vlibfov 0
execute if score #shake_target vlibfov matches 1001.. run scoreboard players set #shake_target vlibfov 1000
execute if score #shake_speed vlibfov matches ..9 run scoreboard players set #shake_speed vlibfov 10
execute if score #shake_speed vlibfov matches 1001.. run scoreboard players set #shake_speed vlibfov 1000
function vlib:shake/internal/params
function vlib:shake/internal/start
function vlib:shake/internal/view_set

execute store result storage vlib:view/here yaw float 0.001 run data get entity @s Rotation[0] 1000
execute store result storage vlib:view/here pitch float 0.001 run data get entity @s Rotation[1] 1000
function vlib:view/lock with storage vlib:view/here

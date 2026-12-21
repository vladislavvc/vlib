$data modify storage vlib:view/request yaw set value $(yaw)
$data modify storage vlib:view/request pitch set value $(pitch)
execute store result score #t vlibfov run data get storage vlib:view/request yaw 640
scoreboard players add #t vlibfov 450
scoreboard players operation #t vlibfov /= #lock_step vlibfov
scoreboard players operation #t vlibfov %= #lock_yaws vlibfov
scoreboard players operation #lock_l vlibfov = #t vlibfov
execute if score #t vlibfov matches 128.. run scoreboard players remove #t vlibfov 256
execute store result storage vlib:view yaw float 1.40625 run scoreboard players get #t vlibfov
execute store result score #t vlibfov run data get storage vlib:view/request pitch 640
scoreboard players add #t vlibfov 450
scoreboard players operation #t vlibfov /= #lock_step vlibfov
execute if score #t vlibfov matches ..-64 run scoreboard players set #t vlibfov -63
execute if score #t vlibfov matches 64.. run scoreboard players set #t vlibfov 63
execute store result storage vlib:view pitch float 1.40625 run scoreboard players get #t vlibfov
scoreboard players add #t vlibfov 63
scoreboard players operation #t vlibfov *= #lock_yaws vlibfov
scoreboard players operation #lock_l vlibfov += #t vlibfov
scoreboard players set #vlock vlibfov 1

execute if score #shake_on vlibfov matches 1 run function vlib:shake/internal/tick
execute if score #active vlibfov matches 1 run function vlib:fov/internal/step
execute if score #roll_active vlibfov matches 1 run function vlib:roll/internal/step
function vlib:fov/internal/water_vision
function vlib:fov/internal/hand_flag
function vlib:fov/internal/output
scoreboard players add #timer vlibfov 1
execute if score #timer vlibfov matches 20.. run function vlib:fov/internal/hand_fix
execute if score #vlock vlibfov matches 1 as @e[type=text_display,tag=vlib.see_through,tag=!vlib.st_on] run function vlib:view/internal/st_on
execute if score #vlock vlibfov matches 0 as @e[type=text_display,tag=vlib.st_on] run function vlib:view/internal/st_off

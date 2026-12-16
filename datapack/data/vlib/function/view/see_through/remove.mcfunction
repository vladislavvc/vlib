# Run as a text_display added with vlib:view/see_through/add
execute if entity @s[tag=vlib.st_on] run function vlib:view/internal/st_off
tag @s remove vlib.see_through

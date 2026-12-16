# Run as a text_display with see_through:1b: it follows the view lock too.
# While the lock is on, vlib sets its text_opacity to 253 (the mark the shader reads), after it back to 255.
tag @s add vlib.see_through
execute if score #vlock vlibfov matches 1 run function vlib:view/internal/st_on

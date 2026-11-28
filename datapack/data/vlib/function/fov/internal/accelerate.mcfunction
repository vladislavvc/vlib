scoreboard players operation #dv vlibfov = #acceleration vlibfov
scoreboard players operation #dv vlibfov *= #dir vlibfov
scoreboard players operation #velocity vlibfov += #dv vlibfov
scoreboard players operation #max_v vlibfov = #speed vlibfov
scoreboard players operation #max_v vlibfov *= #dir vlibfov
execute if score #dir vlibfov matches 1 if score #velocity vlibfov > #max_v vlibfov run scoreboard players operation #velocity vlibfov = #max_v vlibfov
execute if score #dir vlibfov matches -1 if score #velocity vlibfov < #max_v vlibfov run scoreboard players operation #velocity vlibfov = #max_v vlibfov

execute if score #abs_v vlibfov <= #acceleration vlibfov run return run scoreboard players operation #velocity vlibfov = #dir vlibfov
scoreboard players operation #dv vlibfov = #acceleration vlibfov
scoreboard players operation #dv vlibfov *= #dir vlibfov
scoreboard players operation #velocity vlibfov -= #dv vlibfov

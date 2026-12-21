scoreboard players operation #lock_e vlibfov = #lock_l vlibfov
scoreboard players operation #t vlibfov = #lock_l vlibfov
scoreboard players operation #t vlibfov %= #c64 vlibfov
scoreboard players operation #t vlibfov *= #c12000 vlibfov
scoreboard players operation #F vlibfov += #t vlibfov
scoreboard players operation #t vlibfov = #lock_l vlibfov
scoreboard players operation #t vlibfov /= #c64 vlibfov
scoreboard players operation #t vlibfov %= #c16 vlibfov
scoreboard players add #t vlibfov 1
scoreboard players operation #t vlibfov *= #c288000 vlibfov
scoreboard players operation #R vlibfov += #t vlibfov
scoreboard players operation #lock_c vlibfov = #lock_l vlibfov
scoreboard players operation #lock_c vlibfov /= #c1024 vlibfov

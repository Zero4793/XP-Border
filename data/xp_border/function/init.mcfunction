# Zero_4793
say XP Border Loaded!

scoreboard objectives add zero.xp_border.target dummy
scoreboard objectives add zero.xp_border.size dummy
scoreboard objectives add zero.xp_border.time dummy
scoreboard objectives add zero.xp_border.max_level dummy
scoreboard objectives add zero.xp_level dummy

scoreboard players add server zero.xp_border.target 0
execute if score server zero.xp_border.target matches 0 run worldborder center 0 0
execute if score server zero.xp_border.target matches 0 run worldborder set 15
execute if score server zero.xp_border.target matches 0 run scoreboard players set server zero.xp_border.target 15
execute if score server zero.xp_border.target matches 0 run scoreboard players set server zero.xp_border.time 0
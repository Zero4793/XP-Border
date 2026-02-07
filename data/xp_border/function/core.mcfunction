# Zero_4793

scoreboard players add @a zero.xp_border.max_level 0

# player xp check
execute as @a if dimension minecraft:overworld store result score @s zero.xp_level run experience query @s levels
execute as @a if score @s zero.xp_level > @s zero.xp_border.max_level run scoreboard players add server zero.xp_border.target 16
execute as @a if score @s zero.xp_level > @s zero.xp_border.max_level run scoreboard players add @s zero.xp_border.max_level 1

# border grow
scoreboard players remove server zero.xp_border.time 1
execute store result score server zero.xp_border.size run worldborder get
execute if score server zero.xp_border.time matches ..0 if score server zero.xp_border.target > server zero.xp_border.size run worldborder add 16 8
execute if score server zero.xp_border.time matches ..0 if score server zero.xp_border.target > server zero.xp_border.size as @a at @s run playsound minecraft:block.note_block.iron_xylophone master @s ~ ~ ~ 1 0
execute if score server zero.xp_border.time matches ..0 if score server zero.xp_border.target > server zero.xp_border.size run scoreboard players set server zero.xp_border.time 180
#80t = 4s

# Setzt #deliver siv_tmp auf 1, wenn dieses Geraet gerade vom Siege Table gebaut wurde
# (der Hauptmod setzt es exakt in die Mitte ueber den Tisch: x.5 / y.5 / z.5).
scoreboard players set #deliver siv_tmp 0
execute store result score #x siv_tmp run data get entity @s Pos[0] 1000
execute store result score #y siv_tmp run data get entity @s Pos[1] 1000
execute store result score #z siv_tmp run data get entity @s Pos[2] 1000
scoreboard players operation #x siv_tmp %= #1000 siv_const
scoreboard players operation #y siv_tmp %= #1000 siv_const
scoreboard players operation #z siv_tmp %= #1000 siv_const
execute if block ~ ~-1 ~ siegeweapons:siege_table_block if score #x siv_tmp matches 500 if score #y siv_tmp matches 500 if score #z siv_tmp matches 500 run scoreboard players set #deliver siv_tmp 1

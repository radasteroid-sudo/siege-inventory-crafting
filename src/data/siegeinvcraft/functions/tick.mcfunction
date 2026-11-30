# Jedes neue Geraet wird genau einmal geprueft (Tag siv_checked)
execute as @e[type=siegeweapons:catapult,tag=!siv_checked] at @s run function siegeinvcraft:check_catapult
execute as @e[type=siegeweapons:ballista,tag=!siv_checked] at @s run function siegeinvcraft:check_ballista

# Items, die auf dem Tisch liegen: Verschwindet der Tisch, wird die Schwerkraft wieder eingeschaltet
execute as @e[type=item,tag=siv_item] at @s unless block ~ ~-0.5 ~ siegeweapons:siege_table_block run function siegeinvcraft:release

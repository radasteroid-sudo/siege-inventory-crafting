# Ausgefuehrt als neues Katapult, an seiner Position
tag @s add siv_checked
function siegeinvcraft:detect
execute if score #deliver siv_tmp matches 1 run summon item ~ ~-0.49 ~ {Tags:["siv_item"],Item:{id:"siegeweapons:catapult_item",Count:1b},NoGravity:1b,Motion:[0.0d,0.0d,0.0d],Age:-32768s,PickupDelay:0s,Invulnerable:1b}
execute if score #deliver siv_tmp matches 1 run kill @s

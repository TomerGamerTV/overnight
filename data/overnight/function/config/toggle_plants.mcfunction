# ============================================================
# Overnight - Toggle Plants & Trees
# ============================================================

# Use a temp score to avoid both branches firing in sequence
scoreboard players operation #toggle_temp overnight = #plants_on overnight

# Toggle based on the captured value
execute if score #toggle_temp overnight matches 1 run scoreboard players set #plants_on overnight 0
execute if score #toggle_temp overnight matches 0 run scoreboard players set #plants_on overnight 1

# Feedback
execute if score #plants_on overnight matches 1 run tellraw @s [{"text":"[","color":"dark_gray"},{"text":"☽ Overnight","color":"gold"},{"text":"] ","color":"dark_gray"},{"text":"Plants & Trees growth: ","color":"white"},{"text":"ENABLED","color":"green","bold":true}]
execute if score #plants_on overnight matches 0 run tellraw @s [{"text":"[","color":"dark_gray"},{"text":"☽ Overnight","color":"gold"},{"text":"] ","color":"dark_gray"},{"text":"Plants & Trees growth: ","color":"white"},{"text":"DISABLED","color":"red","bold":true}]

# Refresh the menu
function overnight:config/menu

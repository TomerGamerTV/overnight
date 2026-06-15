# ============================================================
# Overnight - Set Plant Growth Rate
# Usage: /function overnight:config/set_plant_rate {rate:100}
# ============================================================

$scoreboard players set #plant_rate overnight $(rate)

$tellraw @s [{"text":"[","color":"dark_gray"},{"text":"☽ Overnight","color":"gold"},{"text":"] ","color":"dark_gray"},{"text":"Plant growth rate set to ","color":"white"},{"text":"$(rate)x","color":"aqua","bold":true}]

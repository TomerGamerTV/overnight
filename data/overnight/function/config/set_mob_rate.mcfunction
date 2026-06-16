# ============================================================
# Overnight - Set Animal Growth Rate
# Usage: /function overnight:config/set_mob_rate {rate:100}
# ============================================================

$scoreboard players set #mob_rate overnight $(rate)

$tellraw @s [{"text":"[","color":"dark_gray"},{"text":"☽ Overnight","color":"gold"},{"text":"] ","color":"dark_gray"},{"text":"Animal growth rate set to ","color":"white"},{"text":"$(rate)x","color":"aqua","bold":true}]

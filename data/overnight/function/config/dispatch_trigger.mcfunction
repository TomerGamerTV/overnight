# ============================================================
# Overnight - Dispatch Trigger
# Handles all trigger-based config interactions
# Called per-player from tick when overnight.click >= 1
# ============================================================

# --- Feature toggles ---
execute if score @s overnight.click matches 1 run function overnight:config/toggle_plants
execute if score @s overnight.click matches 2 run function overnight:config/toggle_mobs

# --- Plant rate presets ---
execute if score @s overnight.click matches 51 run scoreboard players set #plant_rate overnight 50
execute if score @s overnight.click matches 52 run scoreboard players set #plant_rate overnight 100
execute if score @s overnight.click matches 53 run scoreboard players set #plant_rate overnight 200
execute if score @s overnight.click matches 54 run scoreboard players set #plant_rate overnight 500

# Feedback for rate changes
execute if score @s overnight.click matches 51 run tellraw @s [{"text":"[","color":"dark_gray"},{"text":"☽ Overnight","color":"gold"},{"text":"] ","color":"dark_gray"},{"text":"Plant rate set to ","color":"white"},{"text":"50x","color":"aqua","bold":true}]
execute if score @s overnight.click matches 52 run tellraw @s [{"text":"[","color":"dark_gray"},{"text":"☽ Overnight","color":"gold"},{"text":"] ","color":"dark_gray"},{"text":"Plant rate set to ","color":"white"},{"text":"100x","color":"aqua","bold":true}]
execute if score @s overnight.click matches 53 run tellraw @s [{"text":"[","color":"dark_gray"},{"text":"☽ Overnight","color":"gold"},{"text":"] ","color":"dark_gray"},{"text":"Plant rate set to ","color":"white"},{"text":"200x","color":"aqua","bold":true}]
execute if score @s overnight.click matches 54 run tellraw @s [{"text":"[","color":"dark_gray"},{"text":"☽ Overnight","color":"gold"},{"text":"] ","color":"dark_gray"},{"text":"Plant rate set to ","color":"white"},{"text":"500x","color":"aqua","bold":true}]

# Refresh menu after rate change
execute if score @s overnight.click matches 51..54 run function overnight:config/menu

# --- Reset trigger ---
scoreboard players set @s overnight.click 0

# ============================================================
# Overnight Datapack - Load Function
# Initializes scoreboards, sets defaults, and recovers state
# ============================================================

# --- Create scoreboard objectives ---
scoreboard objectives add overnight dummy
scoreboard objectives add overnight.age dummy
scoreboard objectives add overnight.sleep dummy
scoreboard objectives add overnight.click trigger

# --- Set defaults (only on first load - preserves existing config) ---
execute unless score #plants_on overnight matches 0.. run scoreboard players set #plants_on overnight 1
execute unless score #mobs_on overnight matches 0.. run scoreboard players set #mobs_on overnight 0
execute unless score #plant_rate overnight matches 1.. run scoreboard players set #plant_rate overnight 100
execute unless score #mob_rate overnight matches 1.. run scoreboard players set #mob_rate overnight 100

# --- Recovery: if /reload happened mid-sleep, restore gamerules ---
execute if score #is_sleeping overnight matches 1 run function overnight:sleep_stop

# --- Ensure sleeping state is clean ---
scoreboard players set #is_sleeping overnight 0

# --- Load message ---
tellraw @a [{"text":"[","color":"dark_gray"},{"text":"☽ Overnight","color":"gold"},{"text":"] ","color":"dark_gray"},{"text":"v1.0 loaded! ","color":"green"},{"text":"[Open Config]","color":"yellow","bold":true,"clickEvent":{"action":"run_command","value":"/function overnight:config/menu"},"hoverEvent":{"action":"show_text","contents":{"text":"Click to open the configuration menu","color":"yellow"}}}]

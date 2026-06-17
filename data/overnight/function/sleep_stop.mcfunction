# ============================================================
# Overnight Datapack - Sleep Stop
# Triggered when the last sleeping player wakes up
# ============================================================

# --- Restore original randomTickSpeed ---
# Fallback: if original was never saved, default to 3
execute unless score #original_tick overnight matches 1.. run scoreboard players set #original_tick overnight 3
execute store result storage overnight:data speed int 1 run scoreboard players get #original_tick overnight
function overnight:set_tick_speed with storage overnight:data

# --- Restore original doFireTick ---
execute if score #original_fire overnight matches 0 run gamerule doFireTick false
execute unless score #original_fire overnight matches 0 run gamerule doFireTick true

# --- Reset sleeping state ---
scoreboard players set #is_sleeping overnight 0

# --- Notify players ---
tellraw @a [{"text":"[","color":"dark_gray"},{"text":"☽ Overnight","color":"gold"},{"text":"] ","color":"dark_gray"},{"text":"Good morning! Growth speed restored.","color":"gray","italic":true}]

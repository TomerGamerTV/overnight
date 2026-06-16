# ============================================================
# Overnight Datapack - Apply Plant Speed
# Calculates and applies accelerated randomTickSpeed
# ============================================================

# Calculate new speed = original_tick * plant_rate
scoreboard players operation #calc overnight = #original_tick overnight
scoreboard players operation #calc overnight *= #plant_rate overnight

# Store the result in data storage for the macro function
execute store result storage overnight:data speed int 1 run scoreboard players get #calc overnight

# Apply via macro
function overnight:set_tick_speed with storage overnight:data

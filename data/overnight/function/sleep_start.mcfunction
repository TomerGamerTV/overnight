# ============================================================
# Overnight Datapack - Sleep Start
# Triggered once when the first player enters a bed
# ============================================================

# --- Save original gamerule values for later restoration ---
execute store result score #original_tick overnight run gamerule randomTickSpeed
execute store result score #original_fire overnight run gamerule doFireTick

# --- Mark sleeping state as active ---
scoreboard players set #is_sleeping overnight 1

# --- Safety: disable fire spread during tick acceleration ---
gamerule doFireTick false

# --- Apply plant/tree growth acceleration if enabled ---
execute if score #plants_on overnight matches 1 run function overnight:apply_plant_speed

# --- Notify ALL players so it's visible ---
execute if score #plants_on overnight matches 1 run tellraw @a [{"text":"[","color":"dark_gray"},{"text":"☽ Overnight","color":"gold"},{"text":"] ","color":"dark_gray"},{"text":"Growing crops & trees at ","color":"green"},{"score":{"name":"#plant_rate","objective":"overnight"},"color":"aqua"},{"text":"x speed!","color":"green"}]

execute if score #plants_on overnight matches 0 if score #mobs_on overnight matches 1 run tellraw @a [{"text":"[","color":"dark_gray"},{"text":"☽ Overnight","color":"gold"},{"text":"] ","color":"dark_gray"},{"text":"Accelerating animal growth at ","color":"green"},{"score":{"name":"#mob_rate","objective":"overnight"},"color":"aqua"},{"text":"x speed!","color":"green"}]

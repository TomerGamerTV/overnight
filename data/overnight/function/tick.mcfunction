# ============================================================
# Overnight Datapack - Tick Function
# Runs every game tick to detect sleep state transitions
# ============================================================

# --- Count sleeping players (SleepTimer != 0 means in bed) ---
execute store result score #sleep_count overnight if entity @a[nbt=!{SleepTimer:0s}]

# --- State transitions ---

# START sleeping: at least one player is sleeping, but we weren't tracking it yet
execute if score #sleep_count overnight matches 1.. if score #is_sleeping overnight matches 0 run function overnight:sleep_start

# CONTINUE sleeping: players are still sleeping, run per-tick growth logic
execute if score #sleep_count overnight matches 1.. if score #is_sleeping overnight matches 1 run function overnight:sleep_tick

# STOP sleeping: no players are sleeping anymore, restore everything
execute if score #sleep_count overnight matches 0 if score #is_sleeping overnight matches 1 run function overnight:sleep_stop

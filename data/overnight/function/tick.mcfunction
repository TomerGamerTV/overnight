# ============================================================
# Overnight Datapack - Tick Function
# Runs every game tick: handles triggers + sleep detection
# ============================================================

# --- Enable trigger for all players (including newly joined) ---
scoreboard players enable @a overnight.click

# --- Dispatch trigger interactions ---
execute as @a[scores={overnight.click=1..}] run function overnight:config/dispatch_trigger
execute as @a[scores={overnight.click=..-1}] run scoreboard players set @s overnight.click 0

# --- Count sleeping players (SleepTimer != 0 means in bed) ---
execute store result score #sleep_count overnight if entity @a[nbt=!{SleepTimer:0s}]

# --- State transitions ---

# START sleeping: first player just entered bed
execute if score #sleep_count overnight matches 1.. if score #is_sleeping overnight matches 0 run function overnight:sleep_start

# CONTINUE sleeping: run per-tick growth logic
execute if score #sleep_count overnight matches 1.. if score #is_sleeping overnight matches 1 run function overnight:sleep_tick

# STOP sleeping: last player woke up, restore everything
execute if score #sleep_count overnight matches 0 if score #is_sleeping overnight matches 1 run function overnight:sleep_stop

# ============================================================
# Overnight Datapack - Sleep Tick
# Runs every tick while at least one player is sleeping
# ============================================================

# --- Run mob growth if enabled ---
execute if score #mobs_on overnight matches 1 run function overnight:sleep_mob_tick

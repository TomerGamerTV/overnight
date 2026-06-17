# ============================================================
# Overnight Datapack - Configuration Menu
# Interactive chat-based config UI - all buttons use /trigger
# ============================================================

# --- Header ---
tellraw @s {"text":""}
tellraw @s [{"text":"========= ","color":"dark_gray"},{"text":"☽ Overnight Config ☽","color":"gold","bold":true},{"text":" =========","color":"dark_gray"}]
tellraw @s {"text":""}

# --- Plants & Trees toggle ---
execute if score #plants_on overnight matches 1 run tellraw @s [{"text":" Plants & Trees: ","color":"white"},{"text":"[ON]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger overnight.click set 1"},"hoverEvent":{"action":"show_text","contents":{"text":"Click to disable","color":"red"}}},{"text":"  Rate: ","color":"gray"},{"score":{"name":"#plant_rate","objective":"overnight"},"color":"aqua"},{"text":"x","color":"aqua"}]

execute if score #plants_on overnight matches 0 run tellraw @s [{"text":" Plants & Trees: ","color":"white"},{"text":"[OFF]","color":"red","bold":true,"clickEvent":{"action":"run_command","value":"/trigger overnight.click set 1"},"hoverEvent":{"action":"show_text","contents":{"text":"Click to enable","color":"green"}}},{"text":"  Rate: ","color":"gray"},{"score":{"name":"#plant_rate","objective":"overnight"},"color":"dark_gray"},{"text":"x","color":"dark_gray"}]

# --- Animal Growth toggle ---
execute if score #mobs_on overnight matches 1 run tellraw @s [{"text":" Animal Growth:   ","color":"white"},{"text":"[ON]","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger overnight.click set 2"},"hoverEvent":{"action":"show_text","contents":{"text":"Click to disable","color":"red"}}},{"text":"  Rate: ","color":"gray"},{"score":{"name":"#mob_rate","objective":"overnight"},"color":"aqua"},{"text":"x","color":"aqua"}]

execute if score #mobs_on overnight matches 0 run tellraw @s [{"text":" Animal Growth:   ","color":"white"},{"text":"[OFF]","color":"red","bold":true,"clickEvent":{"action":"run_command","value":"/trigger overnight.click set 2"},"hoverEvent":{"action":"show_text","contents":{"text":"Click to enable","color":"green"}}},{"text":"  Rate: ","color":"gray"},{"score":{"name":"#mob_rate","objective":"overnight"},"color":"dark_gray"},{"text":"x","color":"dark_gray"}]

# --- Rate setting commands (for manual input) ---
tellraw @s {"text":""}
tellraw @s [{"text":" Set rates manually (OP only):","color":"gray"}]
tellraw @s [{"text":"   "},{"text":"/function overnight:config/set_plant_rate {rate:N}","color":"yellow","clickEvent":{"action":"suggest_command","value":"/function overnight:config/set_plant_rate {rate:100}"},"hoverEvent":{"action":"show_text","contents":{"text":"Click to type this command","color":"yellow"}}}]
tellraw @s [{"text":"   "},{"text":"/function overnight:config/set_mob_rate {rate:N}","color":"yellow","clickEvent":{"action":"suggest_command","value":"/function overnight:config/set_mob_rate {rate:100}"},"hoverEvent":{"action":"show_text","contents":{"text":"Click to type this command","color":"yellow"}}}]

# --- Quick presets (clickable for all players) ---
tellraw @s {"text":""}
tellraw @s [{"text":" Plant rate presets: ","color":"gray"},{"text":"[50x]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger overnight.click set 51"},"hoverEvent":{"action":"show_text","contents":{"text":"Set plant rate to 50x","color":"yellow"}}},{"text":" "},{"text":"[100x]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger overnight.click set 52"},"hoverEvent":{"action":"show_text","contents":{"text":"Set plant rate to 100x","color":"yellow"}}},{"text":" "},{"text":"[200x]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger overnight.click set 53"},"hoverEvent":{"action":"show_text","contents":{"text":"Set plant rate to 200x","color":"yellow"}}},{"text":" "},{"text":"[500x]","color":"gold","clickEvent":{"action":"run_command","value":"/trigger overnight.click set 54"},"hoverEvent":{"action":"show_text","contents":{"text":"Set plant rate to 500x (may cause lag)","color":"gold"}}}]

# --- Footer ---
tellraw @s {"text":""}
tellraw @s [{"text":"======================================","color":"dark_gray"}]

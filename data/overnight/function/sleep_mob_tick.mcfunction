# ============================================================
# Overnight Datapack - Sleep Mob Tick
# Accelerates baby animal growth each tick during sleep
# ============================================================

# Calculate age addition = mob_rate - 1
# (subtract 1 because the game naturally adds 1 per tick)
scoreboard players operation #mob_addition overnight = #mob_rate overnight
scoreboard players remove #mob_addition overnight 1

# Step 1: Read current Age of each baby animal into a score
execute as @e[type=#overnight:growable_animals,predicate=overnight:is_baby] store result score @s overnight.age run data get entity @s Age

# Step 2: Add the growth bonus to their score
execute as @e[type=#overnight:growable_animals,predicate=overnight:is_baby] run scoreboard players operation @s overnight.age += #mob_addition overnight

# Step 3: Cap at 0 to prevent positive Age values (breeding cooldown side effect)
execute as @e[type=#overnight:growable_animals] if score @s overnight.age matches 1.. run scoreboard players set @s overnight.age 0

# Step 4: Write the updated Age back to the entity
execute as @e[type=#overnight:growable_animals,predicate=overnight:is_baby] store result entity @s Age int 1 run scoreboard players get @s overnight.age

# Randomly place one ruin at player's position.
scoreboard objectives add oneday_rng dummy
scoreboard players random @s oneday_rng 1 3
execute if score @s oneday_rng matches 1 run structure load oneday:surface_ruin_a ~ ~ ~ 0_degrees none true true
execute if score @s oneday_rng matches 2 run structure load oneday:surface_ruin_b ~ ~ ~ 0_degrees none true true
execute if score @s oneday_rng matches 3 run structure load oneday:surface_ruin_c ~ ~ ~ 0_degrees none true true
say [OneDayRuins] Spawned a random ruin.

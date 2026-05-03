scoreboard players operation #temp player.id = @s player.id


execute rotated as @s as @e[tag=player_actor,predicate=game:id/matching_player_id,limit=1] run rotate @s ~ 0

execute if predicate game:input/forward as @e[tag=player_actor,predicate=game:id/matching_player_id] at @s rotated as @s run tp ^ ^ ^0.24
execute if predicate game:input/backward as @e[tag=player_actor,predicate=game:id/matching_player_id] at @s rotated as @s run tp ^ ^ ^-0.12
execute if predicate game:input/left as @e[tag=player_actor,predicate=game:id/matching_player_id] at @s rotated as @s run tp ^0.15 ^ ^
execute if predicate game:input/right as @e[tag=player_actor,predicate=game:id/matching_player_id] at @s rotated as @s run tp ^-0.15 ^ ^
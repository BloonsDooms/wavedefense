scoreboard players operation #temp player.id = @s player.id
execute at @n[type=mannequin,tag=player_actor,predicate=game:id/matching_player_id] rotated as @n[type=mannequin,tag=player_actor,predicate=game:id/matching_player_id] run tp @s ^ ^6 ^-4
ride @a[predicate=game:id/matching_player_id,limit=1] mount @s
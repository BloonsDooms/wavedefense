scoreboard players operation #temp player.id = @s player.id
execute at @n[type=mannequin,tag=player_actor,predicate=game:id/matching_player_id] rotated as @n[type=mannequin,tag=player_actor,predicate=game:id/matching_player_id] if block ^ ^4 ^-3 #air run tp @s ^ ^4 ^-3
execute at @n[type=mannequin,tag=player_actor,predicate=game:id/matching_player_id] rotated as @n[type=mannequin,tag=player_actor,predicate=game:id/matching_player_id] unless block ^ ^4 ^-3.1 #air run tp @s ^ ^3.2 ^
ride @a[predicate=game:id/matching_player_id,limit=1] mount @s
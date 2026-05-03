summon item_display ~ ~ ~ {Tags:["player_actor_camera","init"],teleport_duration:3}
execute store result score @n[distance=..1,type=item_display,tag=player_actor_camera,tag=init] object.id run scoreboard players add .id object.id 1
scoreboard players operation @n[distance=..1,type=item_display,tag=player_actor_camera,tag=init] player.id = @s player.id


scoreboard players operation #temp player.id = @s player.id
execute at @n[type=mannequin,tag=player_actor,predicate=game:id/matching_player_id] run tp @n[distance=..32,type=item_display,tag=player_actor_camera,tag=init] ^ ^-4 ^6

tag @n[distance=..1,type=item_display,tag=player_actor_camera,tag=init] remove init
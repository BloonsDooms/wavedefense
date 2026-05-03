# create a mannequin at the players location and set the skin to that player.

# kill any previous player_actor, there is no reason to have more than one.
execute at @e[type=mannequin,tag=player_actor] if score @n[type=mannequin,tag=player_actor] player.id = @s player.id run kill @n[type=mannequin,tag=player_actor]

# summon new player_actor, and set player.id to match the player, and set the skin to match the player.
summon mannequin ~ ~ ~ {Tags:[game_object,player_actor,init]}
scoreboard players operation @n[type=mannequin,distance=..1,tag=player_actor,tag=init] player.id = @s player.id
execute store result score @n[type=mannequin,distance=..1,tag=player_actor,tag=init] object.id run scoreboard players add .id object.id 1
data modify entity @n[type=mannequin,distance=..1,tag=player_actor,tag=init] profile.id set from entity @s UUID

# tp the player_actor once to the player, to force it to rotate

tag @n[type=mannequin,distance=..1,tag=player_actor,tag=init] remove init

# camera
function game:player/camera/new_player_actor_camera
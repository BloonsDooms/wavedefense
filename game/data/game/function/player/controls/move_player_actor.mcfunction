# tag the correct entity that we are working on
scoreboard players operation #temp player.id = @s player.id
tag @e[tag=player_actor,predicate=game:id/matching_player_id,limit=1] add this


execute rotated as @s as @n[tag=this] run rotate @s ~ 0

# setup angles for math, as well as distance
# need to change the angle if I am rotating
data modify storage utility:math yaw set from entity @n[tag=this,limit=1] Rotation[0]
data modify storage utility:math pitch set value 0
data modify storage utility:math distance set value 0.26

function game:utility/math/normalized_angle with storage utility:math

execute if predicate game:input/forward as @n[tag=this] run data modify entity @n[tag=this,limit=1] Motion[0] set from storage utility:math normalized_angle[0]
execute if predicate game:input/forward as @n[tag=this] run data modify entity @n[tag=this,limit=1] Motion[2] set from storage utility:math normalized_angle[2]
execute if predicate game:input/forward as @n[tag=this,nbt={OnGround:1b}] at @s anchored feet unless block ^ ^ ^0.5 #air if block ^ ^1 ^0.5 #air run data modify entity @n[tag=this] Motion[1] set value 0.4
# need to use motion, for block collisions without any actual work involved
# can probably be done via a block display, with however those things work
#execute if predicate game:input/forward as @e[tag=player_actor,predicate=game:id/matching_player_id] at @s rotated as @s run tp ^ ^ ^0.24
#execute if predicate game:input/backward as @e[tag=player_actor,predicate=game:id/matching_player_id] at @s rotated as @s run tp ^ ^ ^-0.12
#execute if predicate game:input/left as @e[tag=player_actor,predicate=game:id/matching_player_id] at @s rotated as @s run tp ^0.15 ^ ^
#execute if predicate game:input/right as @e[tag=player_actor,predicate=game:id/matching_player_id] at @s rotated as @s run tp ^-0.15 ^ ^

tag @e remove this
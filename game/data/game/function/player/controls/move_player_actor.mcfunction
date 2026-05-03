# tag the correct entity that we are working on
scoreboard players operation #temp player.id = @s player.id
tag @e[tag=player_actor,predicate=game:id/matching_player_id,limit=1] add this


execute rotated as @s as @n[tag=this] run rotate @s ~ 0



# need to use motion, for block collisions without any actual work involved
# can probably be done via a block display, with however those things work
#execute if predicate game:input/forward as @e[tag=player_actor,predicate=game:id/matching_player_id] at @s rotated as @s run tp ^ ^ ^0.24
#execute if predicate game:input/backward as @e[tag=player_actor,predicate=game:id/matching_player_id] at @s rotated as @s run tp ^ ^ ^-0.12
#execute if predicate game:input/left as @e[tag=player_actor,predicate=game:id/matching_player_id] at @s rotated as @s run tp ^0.15 ^ ^
#execute if predicate game:input/right as @e[tag=player_actor,predicate=game:id/matching_player_id] at @s rotated as @s run tp ^-0.15 ^ ^





# this needs to be rewritten.
# probably using tags as flags, and no macros... this is after all being run every tick by every player. Not cool.
# lets start with movement... the players movement vector needs to change directions based on what keys are being pressed.
# I am forced to use angles for normalization, because its the fastest way to calculate the normal vector. Which means I can either do a big "if-else" statement, or I could try to figure out the math, or a hybrid...

execute store result score @s player.yaw run data get entity @s Rotation[0] 10
execute if predicate game:input/forward if predicate game:input/left run scoreboard players remove @s player.yaw 450
execute if predicate game:input/forward if predicate game:input/right run scoreboard players add @s player.yaw 450
execute if predicate game:input/left unless predicate game:input/forward unless predicate game:input/backward run scoreboard players remove @s player.yaw 900
execute if predicate game:input/right unless predicate game:input/forward unless predicate game:input/backward run scoreboard players add @s player.yaw 900
execute if predicate game:input/backward if predicate game:input/left run scoreboard players remove @s player.yaw 1350
execute if predicate game:input/backward if predicate game:input/right run scoreboard players add @s player.yaw 1350
execute if predicate game:input/backward unless predicate game:input/right unless predicate game:input/left run scoreboard players remove @s player.yaw 1800

data modify storage utility:math distance set value 0

execute if predicate game:input/left unless predicate game:input/right run data modify storage utility:math distance set value 0.22
execute if predicate game:input/right unless predicate game:input/left run data modify storage utility:math distance set value 0.22
execute if predicate game:input/backward run data modify storage utility:math distance set value 0.16
execute if predicate game:input/forward run data modify storage utility:math distance set value 0.26


# setup angles for math, as well as distance
# need to change the angle if I ham rotating
execute store result storage utility:math yaw float 0.1 run scoreboard players get @s player.yaw
data modify storage utility:math pitch set value 0



function game:utility/math/normalized_angle with storage utility:math


data modify entity @n[tag=this] Motion[0] set from storage utility:math normalized_angle[0]
data modify entity @n[tag=this] Motion[2] set from storage utility:math normalized_angle[2]

# jump
execute if predicate game:input/forward as @n[tag=this,nbt={OnGround:1b}] at @s anchored feet unless block ^ ^ ^0.5 #game:nonsolid if block ^ ^1 ^0.5 #game:nonsolid run data modify entity @n[tag=this] Motion[1] set value 0.4


# input directions, need the 45s (and also might want to adjust speed for different angles)
#
# wa w wd
#   \|/
# a - - d
#   /|\
# sa s sd
#



# also cause why not
execute if predicate game:input/jump run swing @n[tag=this] mainhand

tag @e remove this
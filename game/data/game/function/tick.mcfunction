# ensure player ID is always set, this will get moved once join/leave is added.
execute as @a unless score @s player.id matches 1.. run function game:utility/id/assign_player_id


# temporary placement of ticking functions
execute as @e[tag=player_actor_camera] run function game:player/camera/tick_player_actor_camera
execute as @a run function game:player/controls/move_player_actor
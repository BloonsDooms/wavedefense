# ensure player ID is always set, this will get moved once join/leave is added.
execute as @a unless score @s player.id matches 1.. run function game:utility/id/assign_player_id
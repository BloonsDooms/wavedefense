# summon entity at 0 0 0, rotate to $(angle) do tp @n ^$(distance) ^ ^, data store coordinates which can then be dropped into wherever I need it. Perfect, literally 0 problems.

# static UUID for perfomance reasons
# not worried about the marker surviving after the operation
kill 0000000a-0000-0000-0000-000000000000
# summon marker at 0, with correct rotation
$summon marker 0.0 0.0 0.0 {UUID:[I;10,0,0,0],Rotation:[$(yaw)f, $(pitch)f]}

$execute as 0000000a-0000-0000-0000-000000000000 at @s run tp ^ ^ ^$(distance)

# store result
data modify storage utility:math normalized_angle set from entity 0000000a-0000-0000-0000-000000000000 Pos

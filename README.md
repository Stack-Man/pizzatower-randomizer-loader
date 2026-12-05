Files modified from a PT decomp to add Room Randomizer loading/handling logic.
Generate seeds using https://github.com/Stack-Man/pizzatower-randomizer

BUGS TODO:

!!! Getting caught by tricky treat ghost crashes the game (invalid room goto)
replace with john ghost logic?

1. kidsparty_escape1 loses track of destroyed shotgun block after destroying during NPT and returning during PT 
2. arbitrary to vertical transition does not bodyslam, does not super jump if holding shotgun, no super jump sound
3. obj_randomizerarrow does not stay outside the sprite bounds of obj_taxi, obj_keydoor, and obj_exitgate, and obj_hungrypillar
4. player does not arrive in taxi/shuttle if obj_stopsign or obj_spaceshuttlestop is the destination
5. player uses door exit anim when entering room at an obj_taxi


FEATURES TODO:

1. Toppin/money tracking
2. custom toppin/gerome/secret completion tracking
2. Lap 2, score, P rank,
3. permanent wartimer in war level
Files modified from a PT decomp to add Room Randomizer loading/handling logic.
Generate seeds using https://github.com/Stack-Man/pizzatower-randomizer

BUGS TODO:

2. no sound when superjumping out of exit down vhall from non up vhall entrance
3. obj_randomizerarrow does not stay outside the sprite bounds of obj_taxi, obj_keydoor, and obj_exitgate, and obj_hungrypillar
4. player does not arrive in taxi/shuttle if obj_stopsign or obj_spaceshuttlestop is the destination
5. restarting after a spaceshuttle does not send you to the entrance room the first time (maybe because of state logic?)


FEATURES TODO:

1. Toppin/money tracking
2. custom toppin/gerome/secret completion tracking
2. Lap 2, score, P rank,
3. permanent wartimer in war level
4. player should bodyslam when exiting up vhall from non down vhall
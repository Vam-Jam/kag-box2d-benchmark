#include "shared_map_funcs.as"

Vec2f SpawnPos = Vec2f(50, 50);

void onInit(CMap@ this) {
    RespawnAll(SpawnPos);
}

void onTick(CRules@ this) { 
    int x = XORRandom(getMap().tilemapwidth * 8);
    int y = XORRandom(getMap().tilemapheight * 8);    

    server_CreateBlob("arrow", 100, Vec2f(x, y));
}

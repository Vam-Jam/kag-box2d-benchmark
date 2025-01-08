#include "shared_map_funcs.as"

Vec2f SpawnPos = Vec2f(50, 350);

void onInit(CMap@ this) {
    RespawnAll(SpawnPos);

    SpawnBlobWithScript("knight", 0, Vec2f(100, 350), {"shield_hold.as", "shield_debug.as"});
    SpawnBlobWithScript("knight", 0, Vec2f(180, 350), {"shield_hold_pulse.as", "shield_debug.as"});
    SpawnBlobWithScript("knight", 0, Vec2f(260, 350), {"shield_hold_blink_slow.as", "shield_debug.as"});
    SpawnBlobWithScript("knight", 0, Vec2f(340, 350), {"shield_hold_blink.as", "shield_debug.as"});
}

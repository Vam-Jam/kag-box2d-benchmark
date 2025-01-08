#include "shared_map_funcs.as"

Vec2f SpawnPos = Vec2f(50, 750);

CBlob@ later;
CBlob@ joint1 = null;
CBlob@ joint2 = null;
bool made = false;
bool ass = false;

int lastTick = 0;

void onInit(CMap@ this) {
    RespawnAll(SpawnPos);

    CBlob@ keg = server_CreateBlobNoInit("keg");
    if (keg !is null) {
        keg.Init();
        keg.setPosition(Vec2f(50, 50));
        keg.getShape().getConsts().debugColor = SColor(255, 0, 0, 255);
    }

    @keg = server_CreateBlobNoInit("keg");
    if (keg !is null) {
        keg.Init();
        // keg.setPosition(Vec2f(50, 50));
        keg.getShape().getConsts().debugColor = SColor(255, 0, 255, 0);
        keg.getShape().getConsts().collisionMaskBits = FilterEnum::BORDER_LEFT | FilterEnum::BLOB | FilterEnum::TILE;
    }


    @later = server_CreateBlobNoInit("keg");
    if (later !is null) {
        later.Init();
        later.setPosition(Vec2f(100, 100));
    }

    // @joint1 = server_CreateBlob("keg", 0, Vec2f(100, 0));
    // @joint2 = server_CreateBlob("keg", 0, Vec2f(120, 0));
}

void onTick(CRules@ this) {
    if (!made && later !is null) {
        ShapeDef def = DefaultShapeDef();
        made = later.getShape().AddBox(def, 6.0f, 6.0f);

        def.filter.categoryBits = FilterEnum::BLOB;
        def.filter.maskBits = FilterEnum::BLOB | FilterEnum::TILE;

        def.isSensor = false;
        def.enableSensorEvents = false;
        def.enableContactEvents = true;
        def.invokeContactCreation = true;
        def.enablePreSolveEvents = true;

        print("made: " + (made ? "true" : "false"));
    }

    if (getControls().ActionKeyPressed(AK_ACTION2)) {
        Vec2f pos = getDriver().getWorldPosFromScreenPos(getControls().getMouseScreenPos());

        CBlob@ blob = server_CreateBlob("keg", XORRandom(6), pos);
        blob.server_SetHealth(1000.0f);
        blob.Tag("invincible");
    }


    if (lastTick + 5 < getGameTime()  && getControls().ActionKeyPressed(AK_EAT)) {
        lastTick = getGameTime();
        print("hey");
        Vec2f pos = getDriver().getWorldPosFromScreenPos(getControls().getMouseScreenPos());

        CBlob@ blob = getMap().getBlobAtPosition(pos);
        if (blob !is null) {
            if (joint1 is null) {
                @joint1 = blob;
            } else if (joint2 is null) {
                @joint2 = blob;
            }
        }
    }

    if (joint1 !is null && joint2 !is null) {
        print("making");
        JointDistanceDef def = DefaultDistanceJointDef();
        def.localAnchorA = Vec2f(0, 0);
        def.localAnchorA = Vec2f(0, 0);
        def.length = 10.0f;
        def.enableSpring = true;
        def.hertz = 15;
        def.collideConnected = false;

        CreateDistanceJoint(joint1, joint2, def);

        @joint1 = null;
        @joint2 = null;
    }
}

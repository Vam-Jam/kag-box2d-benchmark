#include "MapWrapper.as"

void onInit(CRules@ this) {
    this.addCommandID("LoadMap");
    this.addCommandID("LoadMapClient");
    this.addCommandID("SubStep");
}

void onCommand(CRules@ this, u8 cmd, CBitStream @params) {
    if (cmd == this.getCommandID("LoadMap")) {
        string nextMap; 
		if (!params.saferead_string(nextMap)) return;

        LoadMapWrapper(nextMap);

        CBitStream bit;
        bit.write_string(nextMap);
        this.SendCommand(this.getCommandID("LoadMapClient"), bit);
    }
    else if (cmd == this.getCommandID("SubStep")) {
        u8 substep;
        if (!params.saferead_u8(substep)) return;

        getMap().set_u8("BOX2D_SUBSTEP", substep);
    } else if (cmd == this.getCommandID("LoadMapClient") && !isServer() && isClient()) {
        string name = params.read_string();

        LoadMapWrapper(name);
    }
}

void onRender(CRules@ this) {
    if (!ImGui::Begin("Map Loader")) {
        ImGui::End();
        return;
    }


    ImGui::TextColored(SColor(255, 243, 48, 48),"Stress test");
    ImGui::Separator();
    AddMap("Raining Kegs", "raining_kegs");
    AddMap("Ladders", "ladders");
    AddMap("Doors", "doors");
    AddMap("Dirt Spikes", "spikes_dirt");
    AddMap("Stone Spikes", "spikes_stone");
    AddMap("Tiles", "tiles_bedrock");
    AddMap("Overlaps", "overlaps");

    ImGui::Separator();
    ImGui::TextColored(SColor(255, 100, 255, 50), "Test Maps");
    ImGui::Separator();
    AddMap("Basic", "basic");
    AddMap("Water Test", "water_test");
    AddMap("Water Opt", "water-opt");
    AddMap("Jump Spam", "jump_spam");
    AddMap("Wall Slide", "wall_check");
    AddMap("Arrow Spam", "arrow_spam");
    AddMap("New binds", "func_tests");

    ImGui::Separator();
    ImGui::TextColored(SColor(255, 243, 48, 48),"Debugging :skull:");
    ImGui::Separator();
    AddMap("shields", "shields");

    ImGui::End();

    if (!ImGui::Begin("Debug Stats")) {
        ImGui::End();
        return;
    }
    ImGui::TextColored(SColor(255, 243, 48, 48),"Engine Stats");
    
    ImGui::TextColored(SColor(255, 243, 48, 48),"Other Crap");
    ImGui::Separator();
    Vec2f pos = Vec2f_zero;
    if (getControls() != null) {
        pos = getControls().getMouseWorldPos();
    }
    ImGui::Text("Mouse Pos: " + pos.x + "," + pos.y);

    ImGui::End();
}


void AddMap(string &in text, string &in map_name) {
    ImGui::SameLine();
    if (ImGui::Button(text)) {
        SendLoadNextMap(map_name);
    }
}
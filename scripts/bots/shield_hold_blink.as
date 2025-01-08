void onInit(CBlob@ this) {



}

void onTick(CBlob@ this) {
    if (getGameTime() % 2 < 1)
        this.setKeyPressed(key_action2, true);
    else
        this.setKeyPressed(key_action2, false);
}
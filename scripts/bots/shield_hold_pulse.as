string PULSE = "s_pulse";

void onInit(CBlob@ this) {
    this.set_u16(PULSE, 60);

}

void onTick(CBlob@ this) {
    if (this.get_u16(PULSE) > 30) {
        this.setKeyPressed(key_action2, true);
    } else {
        this.setKeyPressed(key_action2, false);
    }

    this.set_u16(PULSE, this.get_u16(PULSE) - 1 );

    if (this.get_u16(PULSE) == 0)
        this.set_u16(PULSE, 60 );
}
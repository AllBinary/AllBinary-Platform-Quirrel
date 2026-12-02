/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud.basic

::LapWidget <- class(::BasicHud) {
    static jclassname = "LapWidget";
    static jpackage = "org.allbinary.game.layer.hud.basic";
    static jinterfaces = " ";
    LAP_STR = null;
    OF_STR = null;
    string = null;

    function initFields_LapWidget() {
        this.LAP_STR = "Lap ";
        this.OF_STR = " of ";
        this.string = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function jinit_LapWidget_3(location, direction, basicColor) {
        ::BasicHud.jinit_BasicHud_4.call(this, location, direction, 2, basicColor);
        this.initFields_LapWidget();
        this.updateMaxHeight = 15;
        this.updateMaxWidth = 40;
        return this;
    }
    

    function update_1(lapInfo) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        stringBuffer.append_1(this.LAP_STR);
        stringBuffer.appendint_1(lapInfo.getCurrentLap_0());
        stringBuffer.append_1(this.OF_STR);
        stringBuffer.appendint_1(lapInfo.getTotalLaps_0());
        this.string = ::jcall(stringBuffer, "toString_0");
    }
    

    function paint_1(graphics) {
        ::BasicHud.paintString_2.call(this, graphics, this.string);
    }
}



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
// package org.allbinary.game.ag.layer.hud.basic.time

::TimeHudWidget <- class(::BasicHud) {
    static jclassname = "TimeHudWidget";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic.time";
    static jinterfaces = " ";
    TIME_STRING = null;
    TIME_CHAR_ARRAY = null;
    offset = 0;
    string = null;
    totalDigits = 0;
    timer = null;

    function initFields_TimeHudWidget() {
        this.TIME_STRING = "Time ";
        this.TIME_CHAR_ARRAY = ['T', 'i', 'm', 'e', ' '];
        this.offset = 0;
        this.string = ::PrimitiveLongSingleton.getInstance_0().ZERO;
        this.totalDigits = 1;
        ;
    }
    

    function getInstance_4(location, direction, basicColor, timer) {
        return ::TimeHudWidget().jinit_TimeHudWidget_5(location, direction, 2, basicColor, timer);
    }
    

    function jinit_TimeHudWidget_5(location, direction, bufferZone, basicColor, timer) {
        ::BasicHud.jinit_BasicHud_4.call(this, location, direction, bufferZone, basicColor);
        this.initFields_TimeHudWidget();
        this.timer = timer;
        this.set_0();
        this.updateMaxHeight = 14;
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.updateMaxWidth = ::jint(font.getSize_0() * 5);
        this.offset = ::jint(font.stringWidth_1(this.TIME_STRING) + ::MyFontProcessor.defaultStringWidth_2(font, 3));
        ::BasicHud.updateMeasurement_1.call(this, graphics);
    }
    

    function update_0() {
        this.timer.update_0();
        this.set_0();
    }
    

    function set_0() {
        this.string = this.timer.getTimeChars_0();
        this.totalDigits = this.timer.getCurrentTotalDigits_0();
    }
    

    function getTimer_0() {
        return this.timer;
    }
    

    function paint_1(graphics) {
        ::BasicHud.paintDX_8.call(this, graphics, this.TIME_CHAR_ARRAY, 0, this.TIME_CHAR_ARRAY.len(), this.string, 0, this.totalDigits, this.offset);
    }
}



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
// package org.allbinary.game.ag.layer.hud.basic.score

::ScoreHudWidget <- class(::NumberStringHud) {
    static jclassname = "ScoreHudWidget";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic.score";
    static jinterfaces = " ";

    function initFields_ScoreHudWidget() {
    }
    

    function getInstance_3(maxscore, location, direction) {
        return ::ScoreHudWidget().jinit_ScoreHudWidget_5(maxscore, location, direction, 2, ::BasicColorFactory.getInstance_0().GREY);
    }
    

    function jinit_ScoreHudWidget_5(maxscore, location, direction, bufferZone, basicColor) {
        ::NumberStringHud.jinit_NumberStringHud_6.call(this, "Pts ", maxscore, location, direction, bufferZone, basicColor);
        this.initFields_ScoreHudWidget();
        this.updateMaxHeight = 14;
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.updateMaxWidth = ::jint(font.getSize_0() * 5);
        ::NumberStringHud.updateMeasurement_1.call(this, graphics);
    }
}



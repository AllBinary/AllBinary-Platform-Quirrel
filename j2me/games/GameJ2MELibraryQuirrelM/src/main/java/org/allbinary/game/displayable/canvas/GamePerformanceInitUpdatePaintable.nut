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
// package org.allbinary.game.displayable.canvas

::GamePerformanceInitUpdatePaintable <- class(::InitUpdatePaintable) {
    static jclassname = "GamePerformanceInitUpdatePaintable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " UpdateMyFontInterface ";
    halfHeight = 0;
    yArray = null;
    myFontProcessor = null;
    baseRefreshHelperCharArray = null;
    defaultStringWidth = 0;
    RED = 0;

    function initFields_GamePerformanceInitUpdatePaintable() {
        this.halfHeight = ::DisplayInfoSingleton.getInstance_0().getLastHalfHeight_0();
        this.yArray = [::jint(this.halfHeight + 30), ::jint(this.halfHeight + 30), ::jint(::jint(this.halfHeight + 30) + 15), ::jint(::jint(this.halfHeight + 30) + 15), ::jint(::jint(this.halfHeight + 30) + 30), ::jint(::jint(this.halfHeight + 30) + 30), ::jint(::jint(this.halfHeight + 30) + 45), ::jint(::jint(this.halfHeight + 30) + 45)];
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.baseRefreshHelperCharArray = ::jnewarray2(0, 0, 0);
        this.defaultStringWidth = 0;
        this.RED = ::jcall(::BasicColorFactory.getInstance_0().RED, "intValue_0");
    }

    function jinit_GamePerformanceInitUpdatePaintable_0() {
        ::InitUpdatePaintable.jinit_InitUpdatePaintable_0.call(this);
        this.initFields_GamePerformanceInitUpdatePaintable();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.defaultStringWidth = ::MyFontProcessor.defaultStringWidth_2(font, 2);
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function init_0() {
    }
    

    function update_0() {
        this.baseRefreshHelperCharArray = ::GameStatisticsFactory.getInstance_0().to2DCharArray_0();
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        graphics.setColor_1(this.RED);
        local charArray = null;
        local charArray2 = null;
        local size2 = 0;
        local size3 = 0;
        local size = ::jint(this.baseRefreshHelperCharArray.len() - 2);
        for (local index = size; (index >= 0); index = ::jint(index - 2)) {
            charArray = this.baseRefreshHelperCharArray[index];
            charArray2 = this.baseRefreshHelperCharArray[::jint(index + 1)];
            size2 = charArray.len();
            size3 = charArray2.len();
            graphics.drawChars_6(charArray, 0, size2, 0, this.yArray[index], 0);
            graphics.drawChars_6(charArray2, 0, size3, ::jint(size2 * this.defaultStringWidth), this.yArray[::jint(index + 1)], 0);
        }
    }
}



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
// package org.allbinary.media

::AllBinaryVisualDebugVibration <- class(::AllBinaryVibrationME) {
    static jclassname = "AllBinaryVisualDebugVibration";
    static jpackage = "org.allbinary.media";
    static jinterfaces = " UpdateMyFontInterface ";
    displayInfoSingleton = null;
    timeDelayHelper = null;
    VIBRATING = null;
    myFontProcessor = null;
    anchor = 0;
    width = 0;

    function initFields_AllBinaryVisualDebugVibration() {
        this.displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(::Integer.staticGet_MAX_VALUE());
        this.VIBRATING = "Vibrating";
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
        this.width = 0;
    }

    function jinit_AllBinaryVisualDebugVibration_0() {
        ::AllBinaryVibrationME.jinit_AllBinaryVibrationME_0.call(this);
        this.initFields_AllBinaryVisualDebugVibration();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.width = font.stringWidth_1(this.VIBRATING);
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function vibrate_3(duration, type_, volume) {
        this.timeDelayHelper.delay = duration;
    }
    

    function paint_1(graphics) {
        if (this.timeDelayHelper.isTimeTNT_0()) {
            this.timeDelayHelper.delay = ::Integer.staticGet_MAX_VALUE();
            this.myFontProcessor.process_1(graphics);
            graphics.drawString_4(this.VIBRATING, ::jint(this.displayInfoSingleton.getLastHalfWidth_0() - ((this.width >> (1 & 31)))), 0, this.anchor);
        }
    }
}



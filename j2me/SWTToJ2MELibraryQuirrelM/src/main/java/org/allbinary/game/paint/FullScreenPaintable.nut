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
// package org.allbinary.game.paint

//SwtToJ2ME
::FullScreenPaintable <- class(::Paintable) {
    static jclassname = "FullScreenPaintable";
    static jpackage = "org.allbinary.game.paint";
    static jinterfaces = " UpdateMyFontInterface ";
    displayInfo = null;
    myFontProcessor = null;
    FULLSCREEN_TEXT = null;
    anchor = 0;
    Y = 0;
    beginWidth = 0;

    function initFields_FullScreenPaintable() {
        this.displayInfo = ::DisplayInfoSingleton.getInstance_0();
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.FULLSCREEN_TEXT = "F11 - Toggle Fullscreen";
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
        this.Y = 0;
        this.beginWidth = 0;
    }
    

    function getInstance_0() {
        return ::FullScreenPaintable().jinit_FullScreenPaintable_0();
    }
    

    function jinit_FullScreenPaintable_0() {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_FullScreenPaintable();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.Y = ::jint(4 * font.getHeight_0());
        this.beginWidth = ((font.stringWidth_1(this.FULLSCREEN_TEXT) >> (1 & 31)));
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        local halfWidth = this.displayInfo.getLastHalfWidth_0();
        local height = this.displayInfo.getLastHeight_0();
        graphics.drawString_4(this.FULLSCREEN_TEXT, ::jint(halfWidth - this.beginWidth), ::jint(height - this.Y), this.anchor);
    }
}



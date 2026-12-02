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

::PressStartMenuPaintable <- class(::Paintable) {
    static jclassname = "PressStartMenuPaintable";
    static jpackage = "org.allbinary.game.paint";
    static jinterfaces = " UpdateMyFontInterface ";
    displayInfo = null;
    PRESS_START = null;
    KEY_START = null;
    MENU_START = null;
    myFontProcessor = null;
    startString = null;
    timeDelayHelper = null;
    flash = false;
    anchor = 0;
    beginWidth = 0;
    line = 0;

    function initFields_PressStartMenuPaintable() {
        this.displayInfo = ::DisplayInfoSingleton.getInstance_0();
        this.PRESS_START = "Press Screen To Start";
        this.KEY_START = "Press or Click F2 To Begin";
        this.MENU_START = "Press Start From The Menu To Begin";
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.startString = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(1100);
        this.flash = false;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
        this.beginWidth = 0;
        this.line = 0;
    }
    

    function jinit_PressStartMenuPaintable_0() {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_PressStartMenuPaintable();
        if (::TouchScreenFactory.getInstance_0().isTouch_0()) {
            this.startString = this.PRESS_START;
        } else if (::AppletUtil.isAppletLoader_1(this)) {
            this.startString = this.KEY_START;
        } else {
            this.startString = this.MENU_START;
        }
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.beginWidth = ((graphics.getFont_0().stringWidth_1(this.startString) >> (1 & 31)));
        this.line = ::jint((::jint(4 * ::MyFontProcessor.defaultCharWidth_1(font))) + ((font.getHeight_0() >> (1 & 31))));
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function paint_1(graphics) {
        if (this.timeDelayHelper.isTimeTNT_0()) {
            if (this.isFlash_0()) {
                this.setFlash_1(false);
            } else {
                this.setFlash_1(true);
            }
        }
        if (this.isFlash_0()) {
            this.myFontProcessor.process_1(graphics);
            graphics.drawString_4(this.startString, ::jint(this.displayInfo.getLastHalfWidth_0() - this.beginWidth), ::jint(this.displayInfo.getLastHeight_0() - this.line), this.anchor);
        }
    }
    

    function setFlash_1(flash) {
        this.flash = flash;
    }
    

    function isFlash_0() {
        return this.flash;
    }
}



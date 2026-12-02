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

//AndroidToJ2ME
::OwnershipPaintable <- class(::Paintable) {
    static jclassname = "OwnershipPaintable";
    static jpackage = "org.allbinary.game.paint";
    static jinterfaces = " UpdateMyFontInterface ";
    logUtil = null;
    displayInfo = null;
    myFontProcessor = null;
    COPYRIGHT = null;
    basicColor = null;
    color = 0;
    anchor = 0;
    COPYRIGHT_Y = 0;
    beginWidth = 0;

    function initFields_OwnershipPaintable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.displayInfo = ::DisplayInfoSingleton.getInstance_0();
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.COPYRIGHT = "AllBinary Copyright (c) 2011";
        this.basicColor = ::BasicColorFactory.getInstance_0().WHITE;
        this.color = ::jcall(this.basicColor, "intValue_0");
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
        this.COPYRIGHT_Y = 0;
        this.beginWidth = 0;
    }
    

    function getInstance_0() {
        return ::OwnershipPaintable().jinit_OwnershipPaintable_0();
    }
    

    function jinit_OwnershipPaintable_0() {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_OwnershipPaintable();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.COPYRIGHT_Y = ::jint(2 * font.getHeight_0());
        this.beginWidth = ((font.stringWidth_1(this.COPYRIGHT) >> (1 & 31)));
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function setBasicColorP_1(basicColor) {
        this.basicColor = basicColor;
        this.color = ::jcall(basicColor, "intValue_0");
    }
    

    function getBasicColorP_0() {
        return this.basicColor;
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        graphics.setColor_1(this.color);
        local halfWidth = this.displayInfo.getLastHalfWidth_0();
        local height = this.displayInfo.getLastHeight_0();
        graphics.drawString_4(this.COPYRIGHT, ::jint(halfWidth - this.beginWidth), ::jint(height - this.COPYRIGHT_Y), this.anchor);
    }
}



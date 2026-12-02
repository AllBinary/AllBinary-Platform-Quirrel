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
// package org.allbinary.graphics.paint

::SimpleTextPaintable <- class(::Paintable) {
    static jclassname = "SimpleTextPaintable";
    static jpackage = "org.allbinary.graphics.paint";
    static jinterfaces = " UpdateMyFontInterface ";
    displayInfoSingleton = null;
    updateMyFontProcessor = null;
    myFontProcessor = null;
    text = null;
    basicColor = null;
    topScoresWidth = 0;
    fontHeight = 0;
    anchor = 0;

    function initFields_SimpleTextPaintable() {
        this.displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        this.updateMyFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.myFontProcessor = this.updateMyFontProcessor;
        ;
        ;
        this.topScoresWidth = 0;
        this.fontHeight = 0;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
    }
    

    function jinit_SimpleTextPaintable_2(text, basicColor) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_SimpleTextPaintable();
        this.text = text;
        this.basicColor = basicColor;
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.topScoresWidth = ((font.stringWidth_1(this.text) >> (1 & 31)));
        this.fontHeight = font.getHeight_0();
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        local width = this.displayInfoSingleton.getLast_0()[this.displayInfoSingleton.WIDTH];
        graphics.setColor_1(::jcall(this.getBasicColorP_0(), "intValue_0"));
        graphics.drawString_4(this.text, ::jint(((width >> (1 & 31))) - this.topScoresWidth), this.fontHeight, this.anchor);
    }
    

    function setBasicColorP_1(basicColor) {
        this.basicColor = basicColor;
    }
    

    function getBasicColorP_0() {
        return this.basicColor;
    }
    

    function setText_1(text) {
        this.text = text;
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function getText_0() {
        return this.text;
    }
}



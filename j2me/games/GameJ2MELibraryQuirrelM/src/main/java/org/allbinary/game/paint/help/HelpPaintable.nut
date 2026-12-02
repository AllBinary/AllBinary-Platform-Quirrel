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
// package org.allbinary.game.paint.help

::HelpPaintable <- class(::Paintable) {
    static jclassname = "HelpPaintable";
    static jpackage = "org.allbinary.game.paint.help";
    static jinterfaces = " UpdateMyFontInterface ";
    displayInfo = null;
    updateMyFontProcessor = null;
    myFontProcessor = null;
    anchor = 0;
    title = null;
    inputInfo = null;
    basicColor = null;
    titleBeginWidth = 0;
    beginWidthArray = null;
    charHeight = 0;

    function initFields_HelpPaintable() {
        this.displayInfo = ::DisplayInfoSingleton.getInstance_0();
        this.updateMyFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
        ;
        this.inputInfo = ::StringUtil.getInstance_0().getArrayInstance_0();
        ;
        this.titleBeginWidth = 0;
        this.beginWidthArray = ::NullUtil.getInstance_0().NULL_INT_ARRAY;
        this.charHeight = 0;
    }
    

    function jinit_HelpPaintable_3(title, backgroundBasicColor, basicColor) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_HelpPaintable();
        this.title = title;
        this.basicColor = basicColor;
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.titleBeginWidth = ((font.stringWidth_1(this.title) >> (1 & 31)));
        this.charHeight = font.getHeight_0();
        local size = this.inputInfo.len();
        for (local index = 0; (index < size); index++) {
            this.beginWidthArray[index] = ((font.stringWidth_1(this.inputInfo[index]) >> (1 & 31)));
        }
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function setInputInfoP_1(inputInfo) {
        this.inputInfo = inputInfo;
        this.beginWidthArray = ::jnewarray(this.inputInfo.len(), 0);
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        local halfWidth = this.displayInfo.getLastHalfWidth_0();
        graphics.setColor_1(::jcall(this.basicColor, "intValue_0"));
        graphics.drawString_4(this.title, ::jint(halfWidth - this.titleBeginWidth), this.charHeight, this.anchor);
        local size = this.inputInfo.len();
        for (local index = 0; (index < size); index++) {
            graphics.drawString_4(this.inputInfo[index], ::jint(halfWidth - this.beginWidthArray[index]), ::jint((::jint(index + 3)) * this.charHeight), this.anchor);
        }
    }
}



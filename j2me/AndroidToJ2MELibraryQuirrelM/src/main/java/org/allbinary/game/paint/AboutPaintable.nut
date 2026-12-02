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
::AboutPaintable <- class(::Paintable) {
    static jclassname = "AboutPaintable";
    static jpackage = "org.allbinary.game.paint";
    static jinterfaces = " UpdateMyFontInterface ";
    displayInfoSingleton = null;
    ABOUT = null;
    info = null;
    developers = null;
    paintableArray = null;
    myFontProcessor = null;
    charHeight = 0;
    aboutBeginWidth = 0;
    infoBeginWidth = null;
    developersBeginWidth = null;
    anchor = 0;

    function initFields_AboutPaintable() {
        this.displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        this.ABOUT = ::CanvasStrings.getInstance_0().ABOUT;
        ;
        ;
        this.paintableArray = [this];
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.charHeight = 0;
        this.aboutBeginWidth = 0;
        ;
        ;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
    }
    

    function getInstance_2(info, developers) {
        return ::AboutPaintable().jinit_AboutPaintable_2(info, developers);
    }
    

    function jinit_AboutPaintable_2(info, developers) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_AboutPaintable();
        this.info = info;
        this.infoBeginWidth = ::jnewarray(this.info.len(), 0);
        this.developers = developers;
        this.developersBeginWidth = ::jnewarray(this.developers.len(), 0);
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.charHeight = font.getHeight_0();
        this.aboutBeginWidth = ((font.stringWidth_1(this.ABOUT) >> (1 & 31)));
        local infoSize = this.info.len();
        for (local index = 0; (index < infoSize); index++) {
            this.infoBeginWidth[index] = ((font.stringWidth_1(this.info[index]) >> (1 & 31)));
        }
        local size = this.developers.len();
        for (local index = 0; (index < size); index++) {
            this.developersBeginWidth[index] = ((font.stringWidth_1(this.developers[index]) >> (1 & 31)));
        }
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function getPaintableArrayInstance_0() {
        return this.paintableArray;
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        local halfWidth = this.displayInfoSingleton.getLastHalfWidth_0();
        graphics.drawString_4(this.ABOUT, ::jint(halfWidth - this.aboutBeginWidth), ::jint(2 * this.charHeight), this.anchor);
        local infoSize = this.info.len();
        for (local index = 0; (index < infoSize); index++) {
            graphics.drawString_4(this.info[index], ::jint(halfWidth - this.infoBeginWidth[index]), ::jint((::jint(4 + index)) * this.charHeight), this.anchor);
        }
        local size = this.developers.len();
        for (local index = 0; (index < size); index++) {
            graphics.drawString_4(this.developers[index], ::jint(halfWidth - this.developersBeginWidth[index]), ::jint((::jint(::jint(5 + infoSize) + index)) * this.charHeight), this.anchor);
        }
    }
}



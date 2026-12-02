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

::StartIntermissionPaintable <- class(::InitUpdatePaintable) {
    static jclassname = "StartIntermissionPaintable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " UpdateMyFontInterface ";
    fontDebugFactory = null;
    basicSetColorUtil = null;
    gameCanvas = null;
    stringArray = null;
    fontSize = 0;
    font = null;
    lastWidth = null;
    updateMyFontProcessor = null;
    myFontProcessor = null;
    basicColor = null;
    color = 0;
    lineYOffsetArray = null;
    hasChanged = false;
    anchor = 0;
    fontHeightP = 0;
    BEGIN_LEVEL = null;
    EMPTY_STRING = null;

    function initFields_StartIntermissionPaintable() {
        this.fontDebugFactory = ::FontDebugFactory.getInstance_0();
        this.basicSetColorUtil = ::BasicColorSetUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        this.updateMyFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.basicColor = ::BasicColorFactory.getInstance_0().BLACK;
        ;
        this.lineYOffsetArray = ::NullUtil.getInstance_0().NULL_INT_ARRAY;
        this.hasChanged = true;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
        this.fontHeightP = 0;
        this.BEGIN_LEVEL = "Begin Level ";
        this.EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function jinit_StartIntermissionPaintable_4(gameCanvas, stringArray, basicColor, font) {
        ::InitUpdatePaintable.jinit_InitUpdatePaintable_0.call(this);
        this.initFields_StartIntermissionPaintable();
        this.gameCanvas = gameCanvas;
        this.stringArray = stringArray;
        this.lastWidth = ::jnewarray(this.stringArray.len(), 0);
        this.setBasicColorP_1(basicColor);
        this.color = ::jcall(basicColor, "intValue_0");
        this.fontSize = font.getSize_0();
        this.font = font;
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.fontHeightP = font.getHeight_0();
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        local existingFont = graphics.getFont_0();
        this.fontDebugFactory.setFont_2(this.font, graphics);
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        this.basicSetColorUtil.setBasicColorP3_3(graphics, this.basicColor, this.color);
        local beginWidth = 0;
        for (local index = ::jint(this.lineYOffsetArray.len() - 1); (index >= 0); index--) {
            if (this.hasChanged) {
                this.lastWidth[index] = ((graphics.getFont_0().stringWidth_1(this.stringArray[index]) >> (1 & 31)));
            }
            beginWidth = this.lastWidth[index];
            graphics.drawString_4(this.stringArray[index], ::jint(displayInfo.getLastHalfWidth_0() - beginWidth), ::jint(displayInfo.getLastHalfHeight_0() - this.lineYOffsetArray[index]), this.anchor);
        }
        this.hasChanged = false;
        this.fontDebugFactory.setFont_2(existingFont, graphics);
    }
    

    function update_0() {
        local level = this.gameCanvas.getLayerManager_0().getGameInfo_0().getCurrentLevel_0();
        this.stringArray[0] = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.BEGIN_LEVEL).appendint_1(level), "toString_0");
        for (local index = ::jint(this.stringArray.len() - 1); (index >= 1); index--) {
            this.stringArray[index] = this.EMPTY_STRING;
        }
    }
    

    function setBasicColorP_1(basicColor) {
        this.basicColor = basicColor;
    }
    

    function getBasicColorP_0() {
        return this.basicColor;
    }
}



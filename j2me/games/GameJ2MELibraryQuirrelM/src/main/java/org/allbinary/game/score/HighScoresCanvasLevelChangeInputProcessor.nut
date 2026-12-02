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
// package org.allbinary.game.score

::HighScoresCanvasLevelChangeInputProcessor <- class(::HighScoresCanvasInputProcessor) {
    static jclassname = "HighScoresCanvasLevelChangeInputProcessor";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " UpdateMyFontInterface ";
    displayInfoSingleton = null;
    INSTRUCTIONS = null;
    myFontProcessor = null;
    anchor = 0;
    fontHeight = 0;

    function initFields_HighScoresCanvasLevelChangeInputProcessor() {
        this.displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        this.INSTRUCTIONS = "(Right = Next Track, Left = Previous Track)";
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
        this.fontHeight = 0;
    }
    

    function jinit_HighScoresCanvasLevelChangeInputProcessor_1(highScoresCanvas) {
        ::HighScoresCanvasInputProcessor.jinit_HighScoresCanvasInputProcessor_1.call(this, highScoresCanvas);
        this.initFields_HighScoresCanvasLevelChangeInputProcessor();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function open_0() {
        ::GameKeyEventHandler.getInstance_0().addListener_1(this);
    }
    

    function close_0() {
        ::GameKeyEventHandler.getInstance_0().removeListener_1(this);
    }
    

    function update_0() {
        local list = this.getGameKeyEventList_0();
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            local anyType = list.objectArray[index];
            local key = ::GameKeyEventUtil.getKey_1(anyType);
            if ((key == ::Canvas.staticGet_RIGHT())) {
                this.getHighScoresCanvas_0().getGameInfo_0().nextGameLevel_0();
            } else if ((key == ::Canvas.staticGet_LEFT())) {
                this.getHighScoresCanvas_0().getGameInfo_0().previousGameLevel_0();
            }
            this.getHighScoresCanvas_0().executeUpdate_0();
        }
        list.clear_0();
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        local width = this.displayInfoSingleton.getLastWidth_0();
        local topScoresWidth = ((graphics.getFont_0().stringWidth_1(this.INSTRUCTIONS) >> (1 & 31)));
        graphics.drawString_4(this.INSTRUCTIONS, ::jint(((width >> (1 & 31))) - topScoresWidth), ::jint(this.fontHeight * 2), this.anchor);
    }
}



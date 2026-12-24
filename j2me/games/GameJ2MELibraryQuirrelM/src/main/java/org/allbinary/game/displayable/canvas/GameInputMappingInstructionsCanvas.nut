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

::GameInputMappingInstructionsCanvas <- class(::GameCommandCanvas) {
    static jclassname = "GameInputMappingInstructionsCanvas";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameInputMappingInstructionsCanvas"];
    drawStringUtil = null;
    TITLE = null;
    instructions = null;
    colorFillPaintable = null;
    anchor = 0;

    function initFields_GameInputMappingInstructionsCanvas() {
        this.drawStringUtil = ::DrawStringUtil.getInstance_0();
        this.TITLE = "Input Instructions";
        this.instructions = ["Add Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the '1' key to select the Fire action)", "2. Make the newly desired input for the selected action.", "(Example: Press 'f' to add it to the selected action)", "Note: If the input is already mapped to another action then it will not be added. You", "will need to deleted from the other action before adding it to another.", "Warning: Not all keys map for a given platform and show as Unknown.", ::StringUtil.getInstance_0().EMPTY_STRING, "Remove Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the key '1' to select the Fire action)", "2. Select a mapped input for the selected action.", "(Example: Press the key '1' to select the '1' key input for the selected Fire action)", "3. Press the Delete Key."];
        ;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
    }
    function staticGet_DISPLAY() {
        if (::GameInputMappingInstructionsCanvas.jclinitstate[0] != 3) {
            ::jclinit(::GameInputMappingInstructionsCanvas);
            if (!("GameInputMappingInstructionsCanvas.DISPLAY" in ::jstatic)) {
                ::jstatic["GameInputMappingInstructionsCanvas.DISPLAY"] <- null;
                ::jstatic["GameInputMappingInstructionsCanvas.DISPLAY"] <- ::Command().jinit_Command_4("Help", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
            }
        }
        return ::jstatic["GameInputMappingInstructionsCanvas.DISPLAY"];
    }
    function staticSet_DISPLAY(value) {
        if (::GameInputMappingInstructionsCanvas.jclinitstate[0] != 3) ::jclinit(::GameInputMappingInstructionsCanvas);
        ::jstatic["GameInputMappingInstructionsCanvas.DISPLAY"] <- value;
        return value;
    };
    function staticGet_CLOSE() {
        if (::GameInputMappingInstructionsCanvas.jclinitstate[0] != 3) {
            ::jclinit(::GameInputMappingInstructionsCanvas);
            if (!("GameInputMappingInstructionsCanvas.CLOSE" in ::jstatic)) {
                ::jstatic["GameInputMappingInstructionsCanvas.CLOSE"] <- null;
                ::jstatic["GameInputMappingInstructionsCanvas.CLOSE"] <- ::Command().jinit_Command_4("Close", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
            }
        }
        return ::jstatic["GameInputMappingInstructionsCanvas.CLOSE"];
    }
    function staticSet_CLOSE(value) {
        if (::GameInputMappingInstructionsCanvas.jclinitstate[0] != 3) ::jclinit(::GameInputMappingInstructionsCanvas);
        ::jstatic["GameInputMappingInstructionsCanvas.CLOSE"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("GameInputMappingInstructionsCanvas.NAME" in ::jstatic)) ::jstatic["GameInputMappingInstructionsCanvas.NAME"] <- "GameInputMappingInstructionsCanvas";
        return ::jstatic["GameInputMappingInstructionsCanvas.NAME"];
    }
    function staticSet_NAME(value) {
        if (::GameInputMappingInstructionsCanvas.jclinitstate[0] != 3) ::jclinit(::GameInputMappingInstructionsCanvas);
        ::jstatic["GameInputMappingInstructionsCanvas.NAME"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameInputMappingInstructionsCanvas, ["DISPLAY", "CLOSE", "NAME"]);
    }
    

    function jinit_GameInputMappingInstructionsCanvas_2(commandListener, allBinaryGameLayerManager) {
        if (::GameInputMappingInstructionsCanvas.jclinitstate[0] != 3) ::jclinit(::GameInputMappingInstructionsCanvas);
        ::GameCommandCanvas.jinit_GameCommandCanvas_4.call(this, commandListener, ::GameInputMappingInstructionsCanvas.staticGet_NAME(), allBinaryGameLayerManager.getBackgroundBasicColor_0(), allBinaryGameLayerManager.getForegroundBasicColor_0());
        this.initFields_GameInputMappingInstructionsCanvas();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.colorFillPaintable = ::ColorFillPaintableFactory.getInstance_0().getInstance_2(allBinaryGameLayerManager.getBackgroundBasicColor_0(), false);
        return this;
    }
    

    function initCommands_1(cmdListener) {
        this.removeAllCommands_0();
        this.addCommand_1(::GameInputMappingInstructionsCanvas.staticGet_CLOSE());
        this.setCommandListener_1(cmdListener);
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        this.colorFillPaintable.paint_1(graphics);
        local halfWidth = this.displayInfo.getLastHalfWidth_0();
        local beginWidth = ((graphics.getFont_0().stringWidth_1(this.TITLE) >> (1 & 31)));
        graphics.setColor_1(this.foregroundColor);
        graphics.drawString_4(this.TITLE, ::jint(halfWidth - beginWidth), this.fontHeight, this.anchor);
        this.drawStringUtil.drawCenterStrings_6(graphics, this.instructions, this.displayInfo.getLastWidth_0(), this.fontHeight, halfWidth, (3 * this.fontHeight));
        ::GameCommandCanvas.paint_1.call(this, graphics);
    }
}



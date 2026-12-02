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

::DemoCanvasBasicStartInputProcessor <- class(::BasicMenuInputProcessor) {
    static jclassname = "DemoCanvasBasicStartInputProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";

    function initFields_DemoCanvasBasicStartInputProcessor() {
    }
    

    function jinit_DemoCanvasBasicStartInputProcessor_2(gameKeyEventList, gameCanvas) {
        ::BasicMenuInputProcessor.jinit_BasicMenuInputProcessor_3.call(this, gameKeyEventList, ::jint(-1), gameCanvas);
        this.initFields_DemoCanvasBasicStartInputProcessor();
        return this;
    }
    

    function processInputList_0() {
        local list = this.getGameKeyEventList_0();
        local size = list.size_0();
        local gameKeyEvent = null;
        for (local index = 0; (index < size); index++) {
            gameKeyEvent = list.objectArray[index];
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Start GameKey: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", gameKeyEvent)), "toString_0"), this, ::GameInputStrings.getInstance_0().PROCESS_INPUT);
        }
        this.getCanvas_0().getCustomCommandListener_0().commandAction_2(::GameCommandsFactory.getInstance_0().START_COMMAND, ::NullCanvas.staticGet_NULL_CANVAS());
        return size;
    }
}



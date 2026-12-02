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

::GameCanvasInputProcessor <- class(::InputProcessor) {
    static jclassname = "GameCanvasInputProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    logUtil = null;
    allBinaryGameCanvas = null;
    downGameKeyEventHandler = null;
    upGameKeyEventHandler = null;
    downKeyEventHandler = null;
    smallIntegerSingletonFactory = null;
    inputToGameKeyMapping = null;
    NONE = null;
    gameKeyEventFactory = null;

    function initFields_GameCanvasInputProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.downGameKeyEventHandler = ::DownGameKeyEventHandler.getInstance_0();
        this.upGameKeyEventHandler = ::UpGameKeyEventHandler.getInstance_0();
        this.downKeyEventHandler = ::DownKeyEventHandler.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.inputToGameKeyMapping = ::PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0();
        this.NONE = ::GameKeyFactory.getInstance_0().NONE;
        this.gameKeyEventFactory = ::GameKeyEventFactory.getInstance_0();
    }
    

    function jinit_GameCanvasInputProcessor_1(allBinaryGameCanvas) {
        ::InputProcessor.jinit_InputProcessor_0.call(this);
        this.initFields_GameCanvasInputProcessor();
        this.allBinaryGameCanvas = allBinaryGameCanvas;
        this.inputToGameKeyMapping.init_1(this.allBinaryGameCanvas);
        return this;
    }
    

    function keyPressedByDevice_2(keyCode, deviceId) {
        try {
            local gameKey = this.inputToGameKeyMapping.getInstanceForCanvas_2(this.allBinaryGameCanvas, keyCode);
            if ((gameKey != this.NONE)) {
                local gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput_2(this.allBinaryGameCanvas, gameKey);
                this.downGameKeyEventHandler.fireEvent_1(gameKeyEvent);
                this.downGameKeyEventHandler.getInstanceForDevice_1(deviceId).fireEvent_1(gameKeyEvent);
            } else {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.gameInputStrings.NO_KEY).appendint_1(keyCode), "toString_0"), this, this.gameInputStrings.ADD_KEY_EVENT);
            }
            local keyCodeAsInteger = this.smallIntegerSingletonFactory.getAtNoThrow_1(keyCode);
            this.downKeyEventHandler.fireEventI_1(keyCodeAsInteger);
            this.downKeyEventHandler.getInstanceForDevice_1(deviceId).fireEventI_1(keyCodeAsInteger);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function keyReleasedByDevice_3(canvas, keyCode, deviceId) {
        this.removeGameKeyEvent_4(canvas, keyCode, deviceId, false);
    }
    

    function removeGameKeyEvent_4(canvas, keyCode, deviceId, repeated) {
        try {
            local gameKey = this.inputToGameKeyMapping.getInstanceForCanvas_2(canvas, keyCode);
            if ((gameKey != this.NONE)) {
                local gameKeyEventSourceInterface = canvas;
                local gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput_2(gameKeyEventSourceInterface, gameKey);
                this.upGameKeyEventHandler.fireEvent_1(gameKeyEvent);
                this.upGameKeyEventHandler.getInstanceForDevice_1(deviceId).fireEvent_1(gameKeyEvent);
            } else {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.gameInputStrings.NO_KEY).appendint_1(keyCode), "toString_0"), this, this.gameInputStrings.REMOVE_KEY_EVENT);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4("Key Event Error", this, this.gameInputStrings.REMOVE_KEY_EVENT, e);
            } else {
                throw jcaught1;
            }
        }
    }
}



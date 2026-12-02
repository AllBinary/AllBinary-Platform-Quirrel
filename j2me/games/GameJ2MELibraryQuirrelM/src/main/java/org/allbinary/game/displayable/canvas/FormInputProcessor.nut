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

::FormInputProcessor <- class(::InputProcessor) {
    static jclassname = "FormInputProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    gameKeyEventFactory = null;
    downKeyEventHandler = null;
    upGameKeyEventHandler = null;
    inputFactory = null;
    platformKeyFactory = null;
    allBinaryGameCanvas = null;

    function initFields_FormInputProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.gameKeyEventFactory = ::GameKeyEventFactory.getInstance_0();
        this.downKeyEventHandler = ::DownKeyEventHandler.getInstance_0();
        this.upGameKeyEventHandler = ::UpGameKeyEventHandler.getInstance_0();
        this.inputFactory = ::InputFactory.getInstance_0();
        this.platformKeyFactory = ::PlatformKeyFactory.getInstance_0();
        ;
    }
    

    function jinit_FormInputProcessor_1(allBinaryGameCanvas) {
        ::InputProcessor.jinit_InputProcessor_0.call(this);
        this.initFields_FormInputProcessor();
        this.allBinaryGameCanvas = allBinaryGameCanvas;
        return this;
    }
    

    function keyPressedByDevice_2(keyCode, deviceId) {
        try {
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.inputFactory.KEY_CODE_LABEL).appendint_1(keyCode).append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.inputFactory.DEVICE_ID_LABEL).appendint_1(deviceId), "toString_0"), this, this.gameInputStrings.KEY_PRESSED);
            local input = this.inputFactory.getInstanceById_1(keyCode);
            local gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput_2(this.allBinaryGameCanvas, input);
            this.downKeyEventHandler.fireEventForGameKeyEvent_1(gameKeyEvent);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ADD_KEY_EVENT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function keyReleasedByDevice_3(canvas, keyCode, deviceId) {
        try {
            local input = this.inputFactory.getInstanceById_1(keyCode);
            if (this.platformKeyFactory.isEnter_1(input)) {
                ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.inputFactory.KEY_CODE_LABEL).appendint_1(keyCode).append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.inputFactory.DEVICE_ID_LABEL).appendint_1(deviceId), "toString_0"), this, this.gameInputStrings.KEY_RELEASED);
                local gameKey = ::GameKeyFactory.getInstance_0().KEY_NUM0;
                local gameKeyEventSourceInterface = canvas;
                local gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput_2(gameKeyEventSourceInterface, gameKey);
                this.upGameKeyEventHandler.fireEvent_1(gameKeyEvent);
                this.upGameKeyEventHandler.getInstanceForDevice_1(deviceId).fireEvent_1(gameKeyEvent);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.gameInputStrings.ADD_KEY_EVENT, e);
            } else {
                throw jcaught1;
            }
        }
    }
}



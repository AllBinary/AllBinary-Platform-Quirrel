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
// package org.allbinary.input.motion.button

::TouchButtonInput <- class(::Input) {
    static jclassname = "TouchButtonInput";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " GameKeyEventSourceInterface ";
    logUtil = null;
    gameKeyEventFactory = null;
    TOUCH_BUTTON_SOURCE_ID = 0;
    gameKeyEvent = null;

    function initFields_TouchButtonInput() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.gameKeyEventFactory = ::GameKeyEventFactory.getInstance_0();
        this.TOUCH_BUTTON_SOURCE_ID = this.gameKeyEventFactory.TOUCH_BUTTON_SOURCE_ID;
        this.gameKeyEvent = ::GameKeyEvent.staticGet_NONE();
    }
    

    function jinit_TouchButtonInput_2(id, name) {
        ::Input.jinit_Input_2.call(this, id, name);
        this.initFields_TouchButtonInput();
        local inputFactory = ::InputFactory.getInstance_0();
        inputFactory.add_2(this.getId_0(), this);
        return this;
    }
    

    function update_1(inputToGameKeyMapping) {
        try {
            local gameKey = inputToGameKeyMapping.getInstance_1(this.getId_0());
            this.gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput_2(this, gameKey);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getSourceId_0() {
        return this.TOUCH_BUTTON_SOURCE_ID;
    }
    

    function getGameKeyEvent_0() {
        return this.gameKeyEvent;
    }
}



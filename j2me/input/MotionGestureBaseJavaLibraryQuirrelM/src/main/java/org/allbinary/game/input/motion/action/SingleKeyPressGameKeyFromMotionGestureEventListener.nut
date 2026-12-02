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
// package org.allbinary.game.input.motion.action

::SingleKeyPressGameKeyFromMotionGestureEventListener <- class(::CompleteMotionGestureInputEventListener) {
    static jclassname = "SingleKeyPressGameKeyFromMotionGestureEventListener";
    static jpackage = "org.allbinary.game.input.motion.action";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_SingleKeyPressGameKeyFromMotionGestureEventListener() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0() {
        ::CompleteMotionGestureInputEventListener.jinit_CompleteMotionGestureInputEventListener_0.call(this);
        this.initFields_SingleKeyPressGameKeyFromMotionGestureEventListener();
        return this;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onCompleteMotionGestureInputEvent_1(completeMotionGestureInputEvent) {
        try {
            local gameKeyCompleteMotionGestureInputEvent = completeMotionGestureInputEvent;
            local gameKeyEvent = gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent_0();
            ::PressGameKeyEventHandler.getInstance_0().fireEvent_1(gameKeyEvent);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "onCompleteMotionGestureInputEvent", e);
            } else {
                throw jcaught0;
            }
        }
    }
}



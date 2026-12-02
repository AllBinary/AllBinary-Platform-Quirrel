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
// package org.allbinary.input

//TouchJ2ME
::TouchJ2ME <- class(::JObject) {
    static jclassname = "TouchJ2ME";
    static jpackage = "org.allbinary.input";
    static jinterfaces = " ";
    logUtil = null;
    DEVICE_ID = 0;
    motionRecognizer = null;

    function initFields_TouchJ2ME() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.DEVICE_ID = 0;
        this.motionRecognizer = ::AllMotionRecognizer().jinit_AllMotionRecognizer_0();
    }
    

    function jinit_TouchJ2ME_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchJ2ME();
        local motionGesturesHandler = this.motionRecognizer.getMotionGestureRecognizer_0().getMotionGesturesHandler_0();
        motionGesturesHandler.addListenerInterface_1(::GameMotionGestureListener().jinit_GameMotionGestureListener_1(::MotionGestureReceiveInterfaceFactory.getInstance_0()));
        return this;
    }
    

    function pointerDragged_2(x, y) {
        try {
            this.motionRecognizer.processDraggedMotionEvent_4(x, y, this.DEVICE_ID, 0);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "pointerDragged", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function pointerPressed_2(x, y) {
        try {
            this.motionRecognizer.processStartMotionEvent_4(x, y, this.DEVICE_ID, 0);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "pointerPressed", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function pointerReleased_2(x, y) {
        try {
            this.motionRecognizer.processEndMotionEvent_4(x, y, this.DEVICE_ID, 0);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "pointerReleased", e);
            } else {
                throw jcaught2;
            }
        }
    }
}



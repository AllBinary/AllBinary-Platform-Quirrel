/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion.api1

::GameInputMotionEventProcessorAPI1 <- class(::BaseGameInputMotionEventProcessor) {
    static jclassname = "GameInputMotionEventProcessorAPI1";
    static jpackage = "org.allbinary.android.input.motion.api1";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameInputMotionEventProcessorAPI1"];
    logUtil = null;
    motionRecognizer = null;

    function initFields_GameInputMotionEventProcessorAPI1() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.motionRecognizer = ::AllMotionRecognizer().jinit_AllMotionRecognizer_0();
    }
    function staticGet_instance() {
        if (::GameInputMotionEventProcessorAPI1.jclinitstate[0] != 3) {
            ::jclinit(::GameInputMotionEventProcessorAPI1);
            if (!("GameInputMotionEventProcessorAPI1.instance" in ::jstatic)) {
                ::jstatic["GameInputMotionEventProcessorAPI1.instance"] <- null;
                ::jstatic["GameInputMotionEventProcessorAPI1.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GameInputMotionEventProcessorAPI1.instance"];
    }
    function staticSet_instance(value) {
        if (::GameInputMotionEventProcessorAPI1.jclinitstate[0] != 3) ::jclinit(::GameInputMotionEventProcessorAPI1);
        ::jstatic["GameInputMotionEventProcessorAPI1.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameInputMotionEventProcessorAPI1, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GameInputMotionEventProcessorAPI1.jclinitstate[0] != 3) ::jclinit(::GameInputMotionEventProcessorAPI1);
        if ((::GameInputMotionEventProcessorAPI1.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GameInputMotionEventProcessorAPI1.staticSet_instance(::GameInputMotionEventProcessorAPI1().jinit_GameInputMotionEventProcessorAPI1_0());
        }
        return ::GameInputMotionEventProcessorAPI1.staticGet_instance();
    }
    

    function jinit_GameInputMotionEventProcessorAPI1_0() {
        if (::GameInputMotionEventProcessorAPI1.jclinitstate[0] != 3) ::jclinit(::GameInputMotionEventProcessorAPI1);
        ::BaseGameInputMotionEventProcessor.jinit_BaseGameInputMotionEventProcessor_0.call(this);
        this.initFields_GameInputMotionEventProcessorAPI1();
        return this;
    }
    

    function process_1(motionEvent) {
        try {
            local x = ::jint(motionEvent.getX_0());
            local y = ::jint(motionEvent.getY_0());
            local action = motionEvent.getAction_0();
            if ((action == ::MotionEvent.staticGet_ACTION_DOWN())) {
                this.motionRecognizer.processStartMotionEvent_4(x, y, motionEvent.getDeviceId_0(), 0);
            } else if (((action == ::MotionEvent.staticGet_ACTION_UP()) || (action == ::MotionEvent.staticGet_ACTION_CANCEL()))) {
                this.motionRecognizer.processEndMotionEvent_4(x, y, motionEvent.getDeviceId_0(), 0);
            } else if ((action == ::MotionEvent.staticGet_ACTION_MOVE())) {
                this.motionRecognizer.processDraggedMotionEvent_4(x, y, motionEvent.getDeviceId_0(), 0);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            } else {
                throw jcaught0;
            }
        }
    }
}



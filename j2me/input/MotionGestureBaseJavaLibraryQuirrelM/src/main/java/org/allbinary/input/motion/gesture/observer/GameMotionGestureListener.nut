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
// package org.allbinary.input.motion.gesture.observer

::GameMotionGestureListener <- class(::JObject) {
    static jclassname = "GameMotionGestureListener";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " MotionGestureEventListener ";
    logUtil = null;
    commonStrings = null;
    motionGestureCollection = null;
    touchGestureCollection = null;
    signed = null;

    function initFields_GameMotionGestureListener() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.motionGestureCollection = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.touchGestureCollection = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
    }
    

    function jinit_GameMotionGestureListener_1(signed) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameMotionGestureListener();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.signed = signed;
        return this;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(this.commonStrings.NOT_IMPLEMENTED, this);
    }
    

    function onUpMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onDownMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onLeftMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onRightMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onDiagonalDownRightMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onDiagonalDownLeftMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onDiagonalUpRightMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onDiagonalUpLeftMotionGestureEvent_1(ev) {
        this.onMotionGestureEvent_1(ev);
    }
    

    function onPressedMotionGestureEvent_1(ev) {
        this.touchGestureCollection.add_1(ev.getMotionGesture_0());
    }
    

    function released_1(ev) {
        try {
            this.touchGestureCollection.add_1(ev.getMotionGesture_0());
            this.signed.onMotionGestureCompleted_1(this.touchGestureCollection);
            this.touchGestureCollection.clear_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", ev.getMotionGesture_0()));
            this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), this, "release", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function onScrolledMotionGestureEvent_1(motionGestureEvent) {
    }
    

    function onMotionGestureEvent_1(ev) {
        try {
            local motionGestureInput = ev.getMotionGesture_0();
            if ((motionGestureInput == ::TouchMotionGestureFactory.getInstance_0().PRESSED)) {
                this.onPressedMotionGestureEvent_1(ev);
            } else if ((motionGestureInput == ::TouchMotionGestureFactory.getInstance_0().RELEASED)) {
                this.released_1(ev);
            } else {
                this.motionGestureCollection.add_1(motionGestureInput);
                this.signed.onMotionGestureCompleted_1(this.motionGestureCollection);
                this.motionGestureCollection.clear_0();
                this.touchGestureCollection.clear_0();
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", ev.getMotionGesture_0()));
            this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), this, "onMotionGestureEvent", e);
            } else {
                throw jcaught1;
            }
        }
    }
}



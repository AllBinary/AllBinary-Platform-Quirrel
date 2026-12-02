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

::ReleaseControlledMotionGestureListener <- class(::JObject) {
    static jclassname = "ReleaseControlledMotionGestureListener";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " MotionGestureEventListener ";
    logUtil = null;
    commonStrings = null;
    currentMotionGesture = null;
    isMouseGestureOccurring = false;
    motionGestureCollection = null;
    signed = null;

    function initFields_ReleaseControlledMotionGestureListener() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.currentMotionGesture = ::TouchMotionGestureFactory.getInstance_0().NO_MOTION;
        this.isMouseGestureOccurring = false;
        this.motionGestureCollection = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
    }
    

    function jinit_ReleaseControlledMotionGestureListener_1(signed) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ReleaseControlledMotionGestureListener();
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
        this.isMouseGestureOccurring = true;
        this.currentMotionGesture = ::TouchMotionGestureFactory.getInstance_0().NO_MOTION;
        this.onMotionGestureEvent_1(ev);
    }
    

    function onScrolledMotionGestureEvent_1(motionGestureEvent) {
    }
    

    function released_1(ev) {
        try {
            if ((this.isMouseGestureOccurring == false)) {
                return;
            }
            this.isMouseGestureOccurring = false;
            this.signed.onMotionGestureCompleted_1(this.motionGestureCollection);
            this.motionGestureCollection.clear_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.EXCEPTION_LABEL).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", ev.getMotionGesture_0())), "toString_0"), this, "release", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function onMotionGestureEvent_1(ev) {
        if ((this.isMouseGestureOccurring == false)) {
            return;
        }
        local motionGestureInput = ev.getMotionGesture_0();
        if ((motionGestureInput == ::TouchMotionGestureFactory.getInstance_0().PRESSED)) {
            this.onPressedMotionGestureEvent_1(ev);
        } else if ((motionGestureInput == ::TouchMotionGestureFactory.getInstance_0().RELEASED)) {
            this.released_1(ev);
        } else {
            if ((this.currentMotionGesture != motionGestureInput)) {
                this.currentMotionGesture = motionGestureInput;
                this.motionGestureCollection.add_1(ev.getMotionGesture_0());
            }
        }
    }
}



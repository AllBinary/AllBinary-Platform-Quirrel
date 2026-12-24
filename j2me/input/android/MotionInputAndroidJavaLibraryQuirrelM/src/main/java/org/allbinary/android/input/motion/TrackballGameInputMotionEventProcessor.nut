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
// package org.allbinary.android.input.motion

::TrackballGameInputMotionEventProcessor <- class(::MotionEventProcessor) {
    static jclassname = "TrackballGameInputMotionEventProcessor";
    static jpackage = "org.allbinary.android.input.motion";
    static jinterfaces = " ";
    static jclinitstate = [0, "TrackballGameInputMotionEventProcessor"];
    logUtil = null;
    listener = null;
    commonStrings = null;

    function initFields_TrackballGameInputMotionEventProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.listener = ::SingleKeyPressGameKeyFromMotionGestureEventListener().jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    function staticGet_PROCESSOR() {
        if (::TrackballGameInputMotionEventProcessor.jclinitstate[0] != 3) {
            ::jclinit(::TrackballGameInputMotionEventProcessor);
            if (!("TrackballGameInputMotionEventProcessor.PROCESSOR" in ::jstatic)) {
                ::jstatic["TrackballGameInputMotionEventProcessor.PROCESSOR"] <- null;
                ::jstatic["TrackballGameInputMotionEventProcessor.PROCESSOR"] <- ::TrackballGameInputMotionEventProcessor().jinit_TrackballGameInputMotionEventProcessor_0();
            }
        }
        return ::jstatic["TrackballGameInputMotionEventProcessor.PROCESSOR"];
    }
    function staticSet_PROCESSOR(value) {
        if (::TrackballGameInputMotionEventProcessor.jclinitstate[0] != 3) ::jclinit(::TrackballGameInputMotionEventProcessor);
        ::jstatic["TrackballGameInputMotionEventProcessor.PROCESSOR"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TrackballGameInputMotionEventProcessor, ["PROCESSOR"]);
    }
    

    function getInstance_0() {
        return ::TrackballGameInputMotionEventProcessor.staticGet_PROCESSOR();
    }
    

    function jinit_TrackballGameInputMotionEventProcessor_0() {
        if (::TrackballGameInputMotionEventProcessor.jclinitstate[0] != 3) ::jclinit(::TrackballGameInputMotionEventProcessor);
        ::MotionEventProcessor.jinit_MotionEventProcessor_0.call(this);
        this.initFields_TrackballGameInputMotionEventProcessor();
        return this;
    }
    

    function process_1(motionEvent) {
        try {
            local x = motionEvent.getX_0();
            local y = motionEvent.getY_0();
            if ((x < 0.0)) {
                this.listener.onCompleteMotionGestureInputEvent_1(::LeftTrackballInputToGameKeyEventAction.getInstance_0());
            } else if ((x > 0.0)) {
                this.listener.onCompleteMotionGestureInputEvent_1(::RightTrackballInputToGameKeyEventAction.getInstance_0());
            }
            if ((y < 0.0)) {
                this.listener.onCompleteMotionGestureInputEvent_1(::UpTrackballInputToGameKeyEventAction.getInstance_0());
            } else if ((y > 0.0)) {
                this.listener.onCompleteMotionGestureInputEvent_1(::DownTrackballInputToGameKeyEventAction.getInstance_0());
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



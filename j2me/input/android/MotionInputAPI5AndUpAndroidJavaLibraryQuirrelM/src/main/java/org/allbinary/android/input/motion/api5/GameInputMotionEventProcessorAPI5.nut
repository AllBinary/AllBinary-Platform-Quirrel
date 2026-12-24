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
// package org.allbinary.android.input.motion.api5

::GameInputMotionEventProcessorAPI5 <- class(::BaseGameInputMotionEventProcessor) {
    static jclassname = "GameInputMotionEventProcessorAPI5";
    static jpackage = "org.allbinary.android.input.motion.api5";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameInputMotionEventProcessorAPI5"];
    logUtil = null;
    displayInfo = null;
    motionRecognizerArray = null;
    TOTAL_MINUS_ONE = 0;

    function initFields_GameInputMotionEventProcessorAPI5() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.displayInfo = ::DisplayInfoSingleton.getInstance_0();
        ;
        ;
    }
    function staticGet_instance() {
        if (::GameInputMotionEventProcessorAPI5.jclinitstate[0] != 3) {
            ::jclinit(::GameInputMotionEventProcessorAPI5);
            if (!("GameInputMotionEventProcessorAPI5.instance" in ::jstatic)) {
                ::jstatic["GameInputMotionEventProcessorAPI5.instance"] <- null;
                ::jstatic["GameInputMotionEventProcessorAPI5.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GameInputMotionEventProcessorAPI5.instance"];
    }
    function staticSet_instance(value) {
        if (::GameInputMotionEventProcessorAPI5.jclinitstate[0] != 3) ::jclinit(::GameInputMotionEventProcessorAPI5);
        ::jstatic["GameInputMotionEventProcessorAPI5.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameInputMotionEventProcessorAPI5, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GameInputMotionEventProcessorAPI5.jclinitstate[0] != 3) ::jclinit(::GameInputMotionEventProcessorAPI5);
        if ((::GameInputMotionEventProcessorAPI5.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GameInputMotionEventProcessorAPI5.staticSet_instance(::GameInputMotionEventProcessorAPI5().jinit_GameInputMotionEventProcessorAPI5_0());
        }
        return ::GameInputMotionEventProcessorAPI5.staticGet_instance();
    }
    

    function jinit_GameInputMotionEventProcessorAPI5_0() {
        if (::GameInputMotionEventProcessorAPI5.jclinitstate[0] != 3) ::jclinit(::GameInputMotionEventProcessorAPI5);
        ::BaseGameInputMotionEventProcessor.jinit_BaseGameInputMotionEventProcessor_0.call(this);
        this.initFields_GameInputMotionEventProcessorAPI5();
        local size = ::GameInputMotionInfoAPI5.getInstance_0().MAX_POINTERS;
        this.motionRecognizerArray = ::jnewarray(size, null);
        this.TOTAL_MINUS_ONE = size;
        for (local index = 0; (index < size); index++) {
            this.motionRecognizerArray[index] = ::AllMotionRecognizer().jinit_AllMotionRecognizer_0();
        }
        return this;
    }
    

    function isValid_1(pointerId) {
        if ((pointerId > this.TOTAL_MINUS_ONE)) {
            local message = "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: ";
            ::ForcedLogUtil.log_2((message + ::jstr(pointerId)), this);
            return false;
        } else {
            return true;
        }
    }
    

    function process_1(motionEvent) {
        try {
            local action = motionEvent.getAction_0();
            local total = this.motionRecognizerArray.len();
            if ((total > motionEvent.getPointerCount_0())) {
                total = motionEvent.getPointerCount_0();
            } else {
                local message = "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): ";
                ::ForcedLogUtil.log_2((message + ::jstr(motionEvent.getPointerCount_0())), this);
            }
            local totalMinusOne = ::jint(total - 1);
            if ((action == ::MotionEvent.staticGet_ACTION_DOWN())) {
                for (local pointerIndex = totalMinusOne; (pointerIndex >= 0); pointerIndex--) {
                    local pointerId = motionEvent.getPointerId_1(pointerIndex);
                    if (this.isValid_1(pointerId)) {
                        local scalableListener = this.displayInfo.getScalableListener_0();
                        local x = ::jint((::jfdiv(((motionEvent.getX_1(pointerIndex) - this.displayInfo.getLeft_0())), scalableListener.getRatio_1(this.displayInfo.getRatio_0()))));
                        local y = ::jint((::jfdiv(((motionEvent.getY_1(pointerIndex) - this.displayInfo.getTop_0())), scalableListener.getRatio_1(this.displayInfo.getRatio_0()))));
                        this.motionRecognizerArray[pointerId].processStartMotionEvent_4(x, y, motionEvent.getDeviceId_0(), 0);
                    }
                }
            } else if (((action == ::MotionEvent.staticGet_ACTION_UP()) || (action == ::MotionEvent.staticGet_ACTION_CANCEL()))) {
                for (local pointerIndex = totalMinusOne; (pointerIndex >= 0); pointerIndex--) {
                    local pointerId = motionEvent.getPointerId_1(pointerIndex);
                    if (this.isValid_1(pointerId)) {
                        local scalableListener = this.displayInfo.getScalableListener_0();
                        local x = ::jint((::jfdiv(((motionEvent.getX_1(pointerIndex) - this.displayInfo.getLeft_0())), scalableListener.getRatio_1(this.displayInfo.getRatio_0()))));
                        local y = ::jint((::jfdiv(((motionEvent.getY_1(pointerIndex) - this.displayInfo.getTop_0())), scalableListener.getRatio_1(this.displayInfo.getRatio_0()))));
                        this.motionRecognizerArray[pointerId].processEndMotionEvent_4(x, y, motionEvent.getDeviceId_0(), 0);
                    }
                }
            } else if ((action == ::MotionEvent.staticGet_ACTION_MOVE())) {
                for (local pointerIndex = totalMinusOne; (pointerIndex >= 0); pointerIndex--) {
                    local pointerId = motionEvent.getPointerId_1(pointerIndex);
                    if (this.isValid_1(pointerId)) {
                        local scalableListener = this.displayInfo.getScalableListener_0();
                        local x = ::jint((::jfdiv(((motionEvent.getX_1(pointerIndex) - this.displayInfo.getLeft_0())), scalableListener.getRatio_1(this.displayInfo.getRatio_0()))));
                        local y = ::jint((::jfdiv(((motionEvent.getY_1(pointerIndex) - this.displayInfo.getTop_0())), scalableListener.getRatio_1(this.displayInfo.getRatio_0()))));
                        this.motionRecognizerArray[pointerId].processDraggedMotionEvent_4(x, y, motionEvent.getDeviceId_0(), 0);
                    }
                }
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



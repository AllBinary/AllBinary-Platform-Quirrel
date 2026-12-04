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
// package org.allbinary.input.motion.gesture

::MotionGestureRecognizer <- class(::JObject) {
    static jclassname = "MotionGestureRecognizer";
    static jpackage = "org.allbinary.input.motion.gesture";
    static jinterfaces = " ";
    logUtil = null;
    j2seMath = null;
    origin = null;
    previous = null;
    intermediate = null;
    line = null;
    motionGesturesHandler = null;
    movedMotionGesturesHandler = null;
    scrolledMotionGesturesHandler = null;
    motionEventCircularPool = null;

    function initFields_MotionGestureRecognizer() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.j2seMath = ::J2SEMath.getInstance_0();
        this.origin = ::PointFactory.getInstance_0().ZERO_ZERO;
        this.previous = this.origin;
        this.intermediate = this.origin;
        this.line = ::Line().jinit_Line_2(this.origin, this.origin);
        ;
        ;
        ;
        ;
    }
    

    function jinit_MotionGestureRecognizer_1(id) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionGestureRecognizer();
        this.motionEventCircularPool = ::MotionEventCircularPool.createPool_1(id);
        local motionGesturesHandler = ::BasicEventHandler().jinit_BasicEventHandler_0();
        local movedMotionGesturesHandler = motionGesturesHandler;
        local scrolledMotionGesturesHandler = motionGesturesHandler;
        try {
            motionGesturesHandler = ::BasicMotionGesturesHandler.getInstance_0();
            movedMotionGesturesHandler = ::MovedMotionGesturesHandler.getInstance_0();
            scrolledMotionGesturesHandler = ::ScrolledMotionGesturesHandler.getInstance_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        this.motionGesturesHandler = motionGesturesHandler;
        this.movedMotionGesturesHandler = movedMotionGesturesHandler;
        this.scrolledMotionGesturesHandler = scrolledMotionGesturesHandler;
        return this;
    }
    

    function processPressedMotionEvent_3(current, deviceId, button) {
        this.intermediate = this.origin;
        this.previous = this.origin;
        local event = this.motionEventCircularPool.getInstance_1(::TouchMotionGestureFactory.getInstance_0().PRESSED);
        event.setPreviousPoint_1(this.previous);
        event.setCurrentPoint_1(current);
        this.motionGesturesHandler.fireEvent_1(event);
        return true;
    }
    

    function processReleasedMotionEvent_3(current, deviceId, button) {
        local event = this.motionEventCircularPool.getInstance_1(::TouchMotionGestureFactory.getInstance_0().RELEASED);
        event.setPreviousPoint_1(this.previous);
        event.setCurrentPoint_1(current);
        this.motionGesturesHandler.fireEvent_1(event);
        return true;
    }
    

    function processDraggedMotionEvent_3(current, deviceId, buttonMask) {
        if (((this.previous == this.origin) || (this.intermediate == this.origin))) {
            this.previous = current;
            this.intermediate = current;
            return;
        }
        this.line.setP1_1(this.previous);
        this.line.setP2_1(current);
        local minimumMotionGesture = ::MotionGestureConfigurationFactory.getInstance_0().getMinimumMotionGesture_0();
        if (((this.j2seMath.abs_1(::jtofloat(this.line.getDeltaX_0())) < ::jtofloat(minimumMotionGesture)) && (this.j2seMath.abs_1(::jtofloat(this.line.getDeltaY_0())) < ::jtofloat(minimumMotionGesture)))) {
            this.intermediate = current;
            return;
        }
        local gradient = this.line.getGradient_0();
        local absGradient = this.j2seMath.abs_1(::jtofloat(gradient));
        local conf = ::MotionGestureConfigurationFactory.getInstance_0();
        local touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        local newMotionGesture = touchMotionGestureFactory.NO_MOTION;
        local diagonalToleranceHigher = 12.0;
        local diagonalToleranceLower = 12.0;
        if (conf.isDiagonalMotionGestureAllowed_0()) {
            diagonalToleranceHigher = ((::jint(90 - conf.getDiagonalTolerance_0()))).tofloat();
            diagonalToleranceLower = (conf.getDiagonalTolerance_0()).tofloat();
        }
        if ((absGradient > ::Math.tan_1(::Math.toRadians_1(diagonalToleranceHigher)))) {
            if ((this.line.getDeltaY_0() > 0.0)) {
                newMotionGesture = touchMotionGestureFactory.UP;
            } else {
                newMotionGesture = touchMotionGestureFactory.DOWN;
            }
        } else {
            if ((absGradient < ::Math.tan_1(::Math.toRadians_1(diagonalToleranceLower)))) {
                if ((this.line.getDeltaX_0() > 0.0)) {
                    newMotionGesture = touchMotionGestureFactory.LEFT;
                } else {
                    newMotionGesture = touchMotionGestureFactory.RIGHT;
                }
            } else {
                if ((gradient > 0.0)) {
                    if ((this.line.getDeltaX_0() > 0.0)) {
                        newMotionGesture = touchMotionGestureFactory.DIAGONAL_UP_LEFT;
                    } else {
                        newMotionGesture = touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT;
                    }
                } else {
                    if ((this.line.getDeltaX_0() > 0.0)) {
                        newMotionGesture = touchMotionGestureFactory.DIAGONAL_DOWN_LEFT;
                    } else {
                        newMotionGesture = touchMotionGestureFactory.DIAGONAL_UP_RIGHT;
                    }
                }
            }
        }
        this.previous = current;
        this.intermediate = current;
        local event = this.motionEventCircularPool.getInstance_1(newMotionGesture);
        event.setPreviousPoint_1(this.previous);
        event.setCurrentPoint_1(current);
        this.motionGesturesHandler.fireEvent_1(event);
        return;
    }
    

    function processMovedMotionEvent_3(current, deviceId, button) {
        local event = this.motionEventCircularPool.getInstance_1(::TouchMotionGestureFactory.getInstance_0().NO_MOTION);
        event.setPreviousPoint_1(this.previous);
        event.setCurrentPoint_1(current);
        this.movedMotionGesturesHandler.fireEvent_1(event);
        return true;
    }
    

    function processScrolledMotionEvent_3(current, deviceId, button) {
        local touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        local newMotionGesture = touchMotionGestureFactory.NO_MOTION;
        if ((button > 0)) {
            newMotionGesture = touchMotionGestureFactory.SCROLL_UP;
        } else if ((button < 0)) {
            newMotionGesture = touchMotionGestureFactory.SCROLL_DOWN;
        }
        local event = this.motionEventCircularPool.getInstance_1(newMotionGesture);
        event.setPreviousPoint_1(this.previous);
        event.setCurrentPoint_1(current);
        this.scrolledMotionGesturesHandler.fireEvent_1(event);
        return true;
    }
    

    function getMotionGesturesHandler_0() {
        return this.motionGesturesHandler;
    }
}



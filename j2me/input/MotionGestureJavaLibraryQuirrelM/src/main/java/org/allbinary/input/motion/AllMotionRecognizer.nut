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
// package org.allbinary.input.motion

::AllMotionRecognizer <- class(::MotionRecognizer) {
    static jclassname = "AllMotionRecognizer";
    static jpackage = "org.allbinary.input.motion";
    static jinterfaces = " ";
    static jclinitstate = [0, "AllMotionRecognizer"];
    logUtil = null;
    motionGestureRecognizer = null;
    touchButtonProcessing = false;
    touchButtonRecognizer = null;
    id = 0;
    lastX = 0;
    lastY = 0;

    function initFields_AllMotionRecognizer() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.touchButtonProcessing = false;
        ;
        ;
        ;
        ;
    }
    function staticGet_index() {
        if (::AllMotionRecognizer.jclinitstate[0] != 3) {
            ::jclinit(::AllMotionRecognizer);
            if (!("AllMotionRecognizer.index" in ::jstatic)) {
                ::jstatic["AllMotionRecognizer.index"] <- 0;
                ::jstatic["AllMotionRecognizer.index"] <- 0;
            }
        }
        return ::jstatic["AllMotionRecognizer.index"];
    }
    function staticSet_index(value) {
        if (::AllMotionRecognizer.jclinitstate[0] != 3) ::jclinit(::AllMotionRecognizer);
        ::jstatic["AllMotionRecognizer.index"] <- value;
        return value;
    };
    function staticGet_pointCircularPool() {
        if (::AllMotionRecognizer.jclinitstate[0] != 3) {
            ::jclinit(::AllMotionRecognizer);
            if (!("AllMotionRecognizer.pointCircularPool" in ::jstatic)) {
                ::jstatic["AllMotionRecognizer.pointCircularPool"] <- null;
                ::jstatic["AllMotionRecognizer.pointCircularPool"] <- ::GPointCircularPool().jinit_GPointCircularPool_1(40);
            }
        }
        return ::jstatic["AllMotionRecognizer.pointCircularPool"];
    }
    function staticSet_pointCircularPool(value) {
        if (::AllMotionRecognizer.jclinitstate[0] != 3) ::jclinit(::AllMotionRecognizer);
        ::jstatic["AllMotionRecognizer.pointCircularPool"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AllMotionRecognizer, ["index", "pointCircularPool"]);
    }
    

    function jinit_AllMotionRecognizer_0() {
        if (::AllMotionRecognizer.jclinitstate[0] != 3) ::jclinit(::AllMotionRecognizer);
        ::MotionRecognizer.jinit_MotionRecognizer_0.call(this);
        this.initFields_AllMotionRecognizer();
        this.id = ::jint(::AllMotionRecognizer.staticSet_index(::jint(::AllMotionRecognizer.staticGet_index() + 1)) - 1);
        this.motionGestureRecognizer = ::MotionGestureRecognizer().jinit_MotionGestureRecognizer_1(this.id);
        this.touchButtonRecognizer = ::TouchButtonRecognizer().jinit_TouchButtonRecognizer_0();
        return this;
    }
    

    function processStartMotionEvent_4(x, y, deviceId, modifiers) {
        if (this.touchButtonRecognizer.pressTouchButtonInput_3(x, y, deviceId)) {
            this.touchButtonProcessing = true;
        }
        if (!this.touchButtonProcessing) {
            local point = ::AllMotionRecognizer.staticGet_pointCircularPool().getNextInstance_0();
            point.setX_1(x);
            point.setY_1(y);
            this.motionGestureRecognizer.processPressedMotionEvent_3(point, deviceId, modifiers);
        }
    }
    

    function processEndMotionEvent_4(x, y, deviceId, modifiers) {
        if (this.touchButtonRecognizer.releaseTouchButtonInput_3(x, y, deviceId)) {
        }
        if (!this.touchButtonProcessing) {
            local point = ::AllMotionRecognizer.staticGet_pointCircularPool().getNextInstance_0();
            point.setX_1(x);
            point.setY_1(y);
            this.motionGestureRecognizer.processReleasedMotionEvent_3(point, deviceId, modifiers);
        }
        if (this.touchButtonProcessing) {
            this.touchButtonProcessing = false;
        }
    }
    

    function processDraggedMotionEvent_4(x, y, deviceId, modifiers) {
        if (this.touchButtonProcessing) {
            this.touchButtonRecognizer.pressTouchButtonInput_3(x, y, deviceId);
        }
        if (!this.touchButtonProcessing) {
            local point = ::AllMotionRecognizer.staticGet_pointCircularPool().getNextInstance_0();
            point.setX_1(x);
            point.setY_1(y);
            this.motionGestureRecognizer.processDraggedMotionEvent_3(point, deviceId, modifiers);
        }
    }
    

    function processMovedMotionEvent_4(x, y, deviceId, modifiers) {
        if (((x != this.lastX) || (y != this.lastY))) {
            this.lastX = x;
            this.lastY = y;
            local point = ::AllMotionRecognizer.staticGet_pointCircularPool().getNextInstance_0();
            point.setX_1(x);
            point.setY_1(y);
            this.motionGestureRecognizer.processMovedMotionEvent_3(point, deviceId, modifiers);
        }
    }
    

    function processScrolledMotionEvent_4(x, y, deviceId, modifiers) {
        local point = ::AllMotionRecognizer.staticGet_pointCircularPool().getNextInstance_0();
        point.setX_1(x);
        point.setY_1(y);
        this.motionGestureRecognizer.processScrolledMotionEvent_3(point, deviceId, modifiers);
    }
    

    function getMotionGestureRecognizer_0() {
        return this.motionGestureRecognizer;
    }
}



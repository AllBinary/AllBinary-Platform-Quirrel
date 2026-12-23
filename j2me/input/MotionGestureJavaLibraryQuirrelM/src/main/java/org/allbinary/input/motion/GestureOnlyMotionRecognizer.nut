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

::GestureOnlyMotionRecognizer <- class(::MotionRecognizer) {
    static jclassname = "GestureOnlyMotionRecognizer";
    static jpackage = "org.allbinary.input.motion";
    static jinterfaces = " ";
    motionGestureRecognizer = null;
    id = 0;

    function initFields_GestureOnlyMotionRecognizer() {
        ;
        ;
    }
    function staticGet_index() {
        if (!("GestureOnlyMotionRecognizer.index" in ::jstatic)) {
            ::jstatic["GestureOnlyMotionRecognizer.index"] <- 0;
            ::jstatic["GestureOnlyMotionRecognizer.index"] <- 0;
        }
        return ::jstatic["GestureOnlyMotionRecognizer.index"];
    }
    function staticSet_index(value) {
        ::jstatic["GestureOnlyMotionRecognizer.index"] <- value;
        return value;
    };
    function staticGet_pointCircularPool() {
        if (!("GestureOnlyMotionRecognizer.pointCircularPool" in ::jstatic)) {
            ::jstatic["GestureOnlyMotionRecognizer.pointCircularPool"] <- null;
            ::jstatic["GestureOnlyMotionRecognizer.pointCircularPool"] <- ::GPointCircularPool().jinit_GPointCircularPool_1(40);
        }
        return ::jstatic["GestureOnlyMotionRecognizer.pointCircularPool"];
    }
    function staticSet_pointCircularPool(value) {
        ::jstatic["GestureOnlyMotionRecognizer.pointCircularPool"] <- value;
        return value;
    };
    

    function jinit_GestureOnlyMotionRecognizer_0() {
        ::MotionRecognizer.jinit_MotionRecognizer_0.call(this);
        this.initFields_GestureOnlyMotionRecognizer();
        this.id = ::jint(::GestureOnlyMotionRecognizer.staticSet_index(::jint(::GestureOnlyMotionRecognizer.staticGet_index() + 1)) - 1);
        this.motionGestureRecognizer = ::MotionGestureRecognizer().jinit_MotionGestureRecognizer_1(this.id);
        return this;
    }
    

    function processStartMotionEvent_4(x, y, deviceId, modifiers) {
        local point = ::GestureOnlyMotionRecognizer.staticGet_pointCircularPool().getNextInstance_0();
        point.setX_1(x);
        point.setY_1(y);
        this.motionGestureRecognizer.processPressedMotionEvent_3(point, deviceId, modifiers);
    }
    

    function processEndMotionEvent_4(x, y, deviceId, modifiers) {
        local point = ::GestureOnlyMotionRecognizer.staticGet_pointCircularPool().getNextInstance_0();
        point.setX_1(x);
        point.setY_1(y);
        this.motionGestureRecognizer.processReleasedMotionEvent_3(point, deviceId, modifiers);
    }
    

    function processDraggedMotionEvent_4(x, y, deviceId, modifiers) {
        local point = ::GestureOnlyMotionRecognizer.staticGet_pointCircularPool().getNextInstance_0();
        point.setX_1(x);
        point.setY_1(y);
        this.motionGestureRecognizer.processDraggedMotionEvent_3(point, deviceId, modifiers);
    }
}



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

::MotionGestureEvent <- class(::AllBinaryEventObject) {
    static jclassname = "MotionGestureEvent";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " ";
    motionGesture = null;
    id = 0;
    previousPoint = null;
    currentPoint = null;
    commonLabels = null;

    function initFields_MotionGestureEvent() {
        this.motionGesture = ::TouchMotionGestureFactory.getInstance_0().NO_MOTION;
        ;
        this.previousPoint = ::PointFactory.getInstance_0().ZERO_ZERO;
        this.currentPoint = ::PointFactory.getInstance_0().ZERO_ZERO;
        this.commonLabels = ::CommonLabels.getInstance_0();
    }
    function staticGet_PREVIOUS() {
        if (!("MotionGestureEvent.PREVIOUS" in ::jstatic)) {
            ::jstatic["MotionGestureEvent.PREVIOUS"] <- null;
            ::jstatic["MotionGestureEvent.PREVIOUS"] <- " Previous: ";
        }
        return ::jstatic["MotionGestureEvent.PREVIOUS"];
    }
    function staticSet_PREVIOUS(value) {
        ::jstatic["MotionGestureEvent.PREVIOUS"] <- value;
        return value;
    };
    function staticGet_HASHCODE() {
        if (!("MotionGestureEvent.HASHCODE" in ::jstatic)) {
            ::jstatic["MotionGestureEvent.HASHCODE"] <- null;
            ::jstatic["MotionGestureEvent.HASHCODE"] <- " hashcode: ";
        }
        return ::jstatic["MotionGestureEvent.HASHCODE"];
    }
    function staticSet_HASHCODE(value) {
        ::jstatic["MotionGestureEvent.HASHCODE"] <- value;
        return value;
    };
    

    function jinit_MotionGestureEvent_3(source, id, motionGesture) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, source);
        this.initFields_MotionGestureEvent();
        this.id = id;
        this.setMotionGesture_1(motionGesture);
        return this;
    }
    

    function getMotionGesture_0() {
        return this.motionGesture;
    }
    

    function setMotionGesture_1(motionGesture) {
        this.motionGesture = motionGesture;
    }
    

    function getPreviousPoint_0() {
        return this.previousPoint;
    }
    

    function setPreviousPoint_1(previousPoint) {
        this.previousPoint = previousPoint;
    }
    

    function getCurrentPoint_0() {
        return this.currentPoint;
    }
    

    function setCurrentPoint_1(currentPoint) {
        this.currentPoint = currentPoint;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local stringUtil = ::StringUtil.getInstance_0();
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", this.motionGesture));
        stringBuffer.append_1(this.commonLabels.CURRENT);
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", this.currentPoint));
        stringBuffer.append_1(::MotionGestureEvent.staticGet_PREVIOUS());
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", this.previousPoint));
        stringBuffer.append_1(::MotionGestureEvent.staticGet_HASHCODE());
        stringBuffer.appendint_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", this));
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getId_0() {
        return this.id;
    }
}



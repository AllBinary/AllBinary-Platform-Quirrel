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

::MirrorMotionGestureEventUtil <- class(::JObject) {
    static jclassname = "MirrorMotionGestureEventUtil";
    static jpackage = "org.allbinary.input.motion.gesture";
    static jinterfaces = " ";
    static jclinitstate = [0, "MirrorMotionGestureEventUtil"];
    motionEventCircularPool = null;

    function initFields_MirrorMotionGestureEventUtil() {
        ;
    }
    function staticGet_instance() {
        if (::MirrorMotionGestureEventUtil.jclinitstate[0] != 3) {
            ::jclinit(::MirrorMotionGestureEventUtil);
            if (!("MirrorMotionGestureEventUtil.instance" in ::jstatic)) {
                ::jstatic["MirrorMotionGestureEventUtil.instance"] <- null;
                ::jstatic["MirrorMotionGestureEventUtil.instance"] <- ::MirrorMotionGestureEventUtil().jinit_MirrorMotionGestureEventUtil_0();
            }
        }
        return ::jstatic["MirrorMotionGestureEventUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::MirrorMotionGestureEventUtil.jclinitstate[0] != 3) ::jclinit(::MirrorMotionGestureEventUtil);
        ::jstatic["MirrorMotionGestureEventUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MirrorMotionGestureEventUtil, ["instance"]);
    }
    

    function jinit_MirrorMotionGestureEventUtil_0() {
        if (::MirrorMotionGestureEventUtil.jclinitstate[0] != 3) ::jclinit(::MirrorMotionGestureEventUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MirrorMotionGestureEventUtil();
        this.motionEventCircularPool = ::MotionEventCircularPool.createPool_1(::Integer.staticGet_MAX_VALUE());
        return this;
    }
    

    function mirrorVerticle_2(motionGestureEvent, halfWidth) {
        local event = this.motionEventCircularPool.getInstance_1(motionGestureEvent.getMotionGesture_0());
        local previousNewX = this.getNewX_2(motionGestureEvent.getPreviousPoint_0().getX_0(), halfWidth);
        local currentNewX = this.getNewX_2(motionGestureEvent.getCurrentPoint_0().getX_0(), halfWidth);
        local pointFactory = ::PointFactory.getInstance_0();
        local mirroredPreviousPoint = pointFactory.createXY_2(previousNewX, motionGestureEvent.getPreviousPoint_0().getY_0());
        local mirroredCurrentPoint = pointFactory.createXY_2(currentNewX, motionGestureEvent.getCurrentPoint_0().getY_0());
        event.setPreviousPoint_1(mirroredPreviousPoint);
        event.setCurrentPoint_1(mirroredCurrentPoint);
        return event;
    }
    

    function getNewX_2(x, halfWidth) {
        local newX = 0;
        if ((x > halfWidth)) {
            newX = ::jint(halfWidth - (::jint(x - halfWidth)));
        } else {
            newX = ::jint(halfWidth + (::jint(halfWidth - x)));
        }
        return newX;
    }
    

    function getInstance_0() {
        return ::MirrorMotionGestureEventUtil.staticGet_instance();
    }
}



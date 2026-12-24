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

::MovedMotionGesturesHandler <- class(::BasicEventHandler) {
    static jclassname = "MovedMotionGesturesHandler";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " ";
    static jclinitstate = [0, "MovedMotionGesturesHandler"];

    function initFields_MovedMotionGesturesHandler() {
    }
    function staticGet_SINGLETON() {
        if (::MovedMotionGesturesHandler.jclinitstate[0] != 3) {
            ::jclinit(::MovedMotionGesturesHandler);
            if (!("MovedMotionGesturesHandler.SINGLETON" in ::jstatic)) {
                ::jstatic["MovedMotionGesturesHandler.SINGLETON"] <- null;
                ::jstatic["MovedMotionGesturesHandler.SINGLETON"] <- ::MovedMotionGesturesHandler().jinit_MovedMotionGesturesHandler_0();
            }
        }
        return ::jstatic["MovedMotionGesturesHandler.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::MovedMotionGesturesHandler.jclinitstate[0] != 3) ::jclinit(::MovedMotionGesturesHandler);
        ::jstatic["MovedMotionGesturesHandler.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MovedMotionGesturesHandler, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::MovedMotionGesturesHandler.staticGet_SINGLETON();
    }
    

    function jinit_MovedMotionGesturesHandler_0() {
        if (::MovedMotionGesturesHandler.jclinitstate[0] != 3) ::jclinit(::MovedMotionGesturesHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_MovedMotionGesturesHandler();
        return this;
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local baseMotionGestureEventListener = eventListenerInterface;
        baseMotionGestureEventListener.onMotionGestureEvent_1(eventObject);
    }
}



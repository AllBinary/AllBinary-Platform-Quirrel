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

::BasicMotionGesturesHandler <- class(::BasicEventHandler) {
    static jclassname = "BasicMotionGesturesHandler";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicMotionGesturesHandler"];

    function initFields_BasicMotionGesturesHandler() {
    }
    function staticGet_SINGLETON() {
        if (::BasicMotionGesturesHandler.jclinitstate[0] != 3) {
            ::jclinit(::BasicMotionGesturesHandler);
            if (!("BasicMotionGesturesHandler.SINGLETON" in ::jstatic)) {
                ::jstatic["BasicMotionGesturesHandler.SINGLETON"] <- null;
                ::jstatic["BasicMotionGesturesHandler.SINGLETON"] <- ::BasicMotionGesturesHandler().jinit_BasicMotionGesturesHandler_0();
            }
        }
        return ::jstatic["BasicMotionGesturesHandler.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::BasicMotionGesturesHandler.jclinitstate[0] != 3) ::jclinit(::BasicMotionGesturesHandler);
        ::jstatic["BasicMotionGesturesHandler.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicMotionGesturesHandler, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::BasicMotionGesturesHandler.staticGet_SINGLETON();
    }
    

    function jinit_BasicMotionGesturesHandler_0() {
        if (::BasicMotionGesturesHandler.jclinitstate[0] != 3) ::jclinit(::BasicMotionGesturesHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_BasicMotionGesturesHandler();
        return this;
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local baseMotionGestureEventListener = eventListenerInterface;
        baseMotionGestureEventListener.onMotionGestureEvent_1(eventObject);
    }
}



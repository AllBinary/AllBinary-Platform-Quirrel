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

::ScrolledMotionGesturesHandler <- class(::BasicEventHandler) {
    static jclassname = "ScrolledMotionGesturesHandler";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " ";

    function initFields_ScrolledMotionGesturesHandler() {
    }
    function staticGet_SINGLETON() {
        if (!("ScrolledMotionGesturesHandler.SINGLETON" in ::jstatic)) {
            ::jstatic["ScrolledMotionGesturesHandler.SINGLETON"] <- null;
            ::jstatic["ScrolledMotionGesturesHandler.SINGLETON"] <- ::ScrolledMotionGesturesHandler().jinit_ScrolledMotionGesturesHandler_0();
        }
        return ::jstatic["ScrolledMotionGesturesHandler.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        ::jstatic["ScrolledMotionGesturesHandler.SINGLETON"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ScrolledMotionGesturesHandler.staticGet_SINGLETON();
    }
    

    function jinit_ScrolledMotionGesturesHandler_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_ScrolledMotionGesturesHandler();
        return this;
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local baseMotionGestureEventListener = eventListenerInterface;
        baseMotionGestureEventListener.onScrolledMotionGestureEvent_1(eventObject);
    }
}



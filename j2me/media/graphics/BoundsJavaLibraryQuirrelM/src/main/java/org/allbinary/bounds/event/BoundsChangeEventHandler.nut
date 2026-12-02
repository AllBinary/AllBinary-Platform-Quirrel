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
// package org.allbinary.bounds.event

::BoundsChangeEventHandler <- class(::BasicEventHandler) {
    static jclassname = "BoundsChangeEventHandler";
    static jpackage = "org.allbinary.bounds.event";
    static jinterfaces = " ";

    function initFields_BoundsChangeEventHandler() {
    }
    function staticGet_SINGLETON() {
        if (!("BoundsChangeEventHandler.SINGLETON" in ::jstatic)) {
            ::jstatic["BoundsChangeEventHandler.SINGLETON"] <- null;
            ::jstatic["BoundsChangeEventHandler.SINGLETON"] <- ::BoundsChangeEventHandler().jinit_BoundsChangeEventHandler_0();
        }
        return ::jstatic["BoundsChangeEventHandler.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        ::jstatic["BoundsChangeEventHandler.SINGLETON"] <- value;
        return value;
    };
    

    function jinit_BoundsChangeEventHandler_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_BoundsChangeEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::BoundsChangeEventHandler.staticGet_SINGLETON();
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local boundsChangeEventListener = eventListenerInterface;
        boundsChangeEventListener.onBoundsChangeEvent_1(eventObject);
    }
}



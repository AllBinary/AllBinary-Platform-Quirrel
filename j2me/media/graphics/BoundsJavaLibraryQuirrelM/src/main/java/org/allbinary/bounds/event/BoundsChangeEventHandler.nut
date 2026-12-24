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
    static jclinitstate = [0, "BoundsChangeEventHandler"];

    function initFields_BoundsChangeEventHandler() {
    }
    function staticGet_SINGLETON() {
        if (::BoundsChangeEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::BoundsChangeEventHandler);
            if (!("BoundsChangeEventHandler.SINGLETON" in ::jstatic)) {
                ::jstatic["BoundsChangeEventHandler.SINGLETON"] <- null;
                ::jstatic["BoundsChangeEventHandler.SINGLETON"] <- ::BoundsChangeEventHandler().jinit_BoundsChangeEventHandler_0();
            }
        }
        return ::jstatic["BoundsChangeEventHandler.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::BoundsChangeEventHandler.jclinitstate[0] != 3) ::jclinit(::BoundsChangeEventHandler);
        ::jstatic["BoundsChangeEventHandler.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BoundsChangeEventHandler, ["SINGLETON"]);
    }
    

    function jinit_BoundsChangeEventHandler_0() {
        if (::BoundsChangeEventHandler.jclinitstate[0] != 3) ::jclinit(::BoundsChangeEventHandler);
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



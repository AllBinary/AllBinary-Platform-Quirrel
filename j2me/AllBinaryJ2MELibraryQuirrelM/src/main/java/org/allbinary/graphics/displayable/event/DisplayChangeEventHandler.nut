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
// package org.allbinary.graphics.displayable.event

::DisplayChangeEventHandler <- class(::BasicEventHandler) {
    static jclassname = "DisplayChangeEventHandler";
    static jpackage = "org.allbinary.graphics.displayable.event";
    static jinterfaces = " ";

    function initFields_DisplayChangeEventHandler() {
    }
    function staticGet_SINGLETON() {
        if (!("DisplayChangeEventHandler.SINGLETON" in ::jstatic)) {
            ::jstatic["DisplayChangeEventHandler.SINGLETON"] <- null;
            ::jstatic["DisplayChangeEventHandler.SINGLETON"] <- ::DisplayChangeEventHandler().jinit_DisplayChangeEventHandler_0();
        }
        return ::jstatic["DisplayChangeEventHandler.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        ::jstatic["DisplayChangeEventHandler.SINGLETON"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::DisplayChangeEventHandler.staticGet_SINGLETON();
    }
    

    function jinit_DisplayChangeEventHandler_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_DisplayChangeEventHandler();
        return this;
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local displayChangeEventListener = (eventListenerInterface);
        displayChangeEventListener.onDisplayChangeEvent_1(eventObject);
    }
}



/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::LastDisplayChangeEventHandler <- class(::BasicEventHandler) {
    static jclassname = "LastDisplayChangeEventHandler";
    static jpackage = "org.allbinary.graphics.displayable.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "LastDisplayChangeEventHandler"];

    function initFields_LastDisplayChangeEventHandler() {
    }
    function staticGet_SINGLETON() {
        if (::LastDisplayChangeEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::LastDisplayChangeEventHandler);
            if (!("LastDisplayChangeEventHandler.SINGLETON" in ::jstatic)) {
                ::jstatic["LastDisplayChangeEventHandler.SINGLETON"] <- null;
                ::jstatic["LastDisplayChangeEventHandler.SINGLETON"] <- ::LastDisplayChangeEventHandler().jinit_LastDisplayChangeEventHandler_0();
            }
        }
        return ::jstatic["LastDisplayChangeEventHandler.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::LastDisplayChangeEventHandler.jclinitstate[0] != 3) ::jclinit(::LastDisplayChangeEventHandler);
        ::jstatic["LastDisplayChangeEventHandler.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LastDisplayChangeEventHandler, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::LastDisplayChangeEventHandler.staticGet_SINGLETON();
    }
    

    function jinit_LastDisplayChangeEventHandler_0() {
        if (::LastDisplayChangeEventHandler.jclinitstate[0] != 3) ::jclinit(::LastDisplayChangeEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_LastDisplayChangeEventHandler();
        return this;
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local displayChangeEventListener = (eventListenerInterface);
        displayChangeEventListener.onDisplayChangeEvent_1(eventObject);
    }
}



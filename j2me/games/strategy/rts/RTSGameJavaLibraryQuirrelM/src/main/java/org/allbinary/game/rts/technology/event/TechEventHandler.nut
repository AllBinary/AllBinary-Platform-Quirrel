/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.rts.technology.event

::TechEventHandler <- class(::BasicEventHandler) {
    static jclassname = "TechEventHandler";
    static jpackage = "org.allbinary.game.rts.technology.event";
    static jinterfaces = " ";

    function initFields_TechEventHandler() {
    }
    function staticGet_eventHandler() {
        if (!("TechEventHandler.eventHandler" in ::jstatic)) {
            ::jstatic["TechEventHandler.eventHandler"] <- null;
            ::jstatic["TechEventHandler.eventHandler"] <- ::TechEventHandler().jinit_TechEventHandler_0();
        }
        return ::jstatic["TechEventHandler.eventHandler"];
    }
    function staticSet_eventHandler(value) {
        ::jstatic["TechEventHandler.eventHandler"] <- value;
        return value;
    };
    

    function jinit_TechEventHandler_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_TechEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::TechEventHandler.staticGet_eventHandler();
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local techEventListenerInterface = (eventListenerInterface);
        techEventListenerInterface.onTechEvent_1(eventObject);
    }
}



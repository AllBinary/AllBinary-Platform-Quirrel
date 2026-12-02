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
// package org.allbinary.layer.event

::ScrollMapEventHandler <- class(::BasicEventHandler) {
    static jclassname = "ScrollMapEventHandler";
    static jpackage = "org.allbinary.layer.event";
    static jinterfaces = " ";

    function initFields_ScrollMapEventHandler() {
    }
    function staticGet_SINGLETON() {
        if (!("ScrollMapEventHandler.SINGLETON" in ::jstatic)) {
            ::jstatic["ScrollMapEventHandler.SINGLETON"] <- null;
            ::jstatic["ScrollMapEventHandler.SINGLETON"] <- ::ScrollMapEventHandler().jinit_ScrollMapEventHandler_0();
        }
        return ::jstatic["ScrollMapEventHandler.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        ::jstatic["ScrollMapEventHandler.SINGLETON"] <- value;
        return value;
    };
    

    function jinit_ScrollMapEventHandler_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_ScrollMapEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::ScrollMapEventHandler.staticGet_SINGLETON();
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local scrollMapEventListenerInterface = (eventListenerInterface);
        scrollMapEventListenerInterface.onMoveEvent_1(eventObject);
    }
}



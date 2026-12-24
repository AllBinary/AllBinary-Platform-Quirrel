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
// package org.allbinary.game.midlet

::DemoGameMidletEventHandler <- class(::BasicEventHandler) {
    static jclassname = "DemoGameMidletEventHandler";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " ";
    static jclinitstate = [0, "DemoGameMidletEventHandler"];

    function initFields_DemoGameMidletEventHandler() {
    }
    function staticGet_gameKeyEventHandler() {
        if (::DemoGameMidletEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::DemoGameMidletEventHandler);
            if (!("DemoGameMidletEventHandler.gameKeyEventHandler" in ::jstatic)) {
                ::jstatic["DemoGameMidletEventHandler.gameKeyEventHandler"] <- null;
                ::jstatic["DemoGameMidletEventHandler.gameKeyEventHandler"] <- ::DemoGameMidletEventHandler().jinit_DemoGameMidletEventHandler_0();
            }
        }
        return ::jstatic["DemoGameMidletEventHandler.gameKeyEventHandler"];
    }
    function staticSet_gameKeyEventHandler(value) {
        if (::DemoGameMidletEventHandler.jclinitstate[0] != 3) ::jclinit(::DemoGameMidletEventHandler);
        ::jstatic["DemoGameMidletEventHandler.gameKeyEventHandler"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DemoGameMidletEventHandler, ["gameKeyEventHandler"]);
    }
    

    function jinit_DemoGameMidletEventHandler_0() {
        if (::DemoGameMidletEventHandler.jclinitstate[0] != 3) ::jclinit(::DemoGameMidletEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_DemoGameMidletEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::DemoGameMidletEventHandler.staticGet_gameKeyEventHandler();
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local demoGameMidletEventListener = eventListenerInterface;
        demoGameMidletEventListener.onDemoGameMidletEvent_1(eventObject);
    }
}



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
// package org.allbinary.game.configuration.event

::GameInitializedEventHandler <- class(::BasicEventHandler) {
    static jclassname = "GameInitializedEventHandler";
    static jpackage = "org.allbinary.game.configuration.event";
    static jinterfaces = " ";

    function initFields_GameInitializedEventHandler() {
    }
    function staticGet_gameKeyEventHandler() {
        if (!("GameInitializedEventHandler.gameKeyEventHandler" in ::jstatic)) {
            ::jstatic["GameInitializedEventHandler.gameKeyEventHandler"] <- null;
            ::jstatic["GameInitializedEventHandler.gameKeyEventHandler"] <- ::GameInitializedEventHandler().jinit_GameInitializedEventHandler_0();
        }
        return ::jstatic["GameInitializedEventHandler.gameKeyEventHandler"];
    }
    function staticSet_gameKeyEventHandler(value) {
        ::jstatic["GameInitializedEventHandler.gameKeyEventHandler"] <- value;
        return value;
    };
    

    function jinit_GameInitializedEventHandler_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_GameInitializedEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::GameInitializedEventHandler.staticGet_gameKeyEventHandler();
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local gameInitializedListenerInterface = (eventListenerInterface);
        gameInitializedListenerInterface.onGameInitialized_1(eventObject);
    }
}



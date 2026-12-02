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

::GameFeatureEventHandler <- class(::BasicEventHandler) {
    static jclassname = "GameFeatureEventHandler";
    static jpackage = "org.allbinary.game.configuration.event";
    static jinterfaces = " ";

    function initFields_GameFeatureEventHandler() {
    }
    function staticGet_gameKeyEventHandler() {
        if (!("GameFeatureEventHandler.gameKeyEventHandler" in ::jstatic)) {
            ::jstatic["GameFeatureEventHandler.gameKeyEventHandler"] <- null;
            ::jstatic["GameFeatureEventHandler.gameKeyEventHandler"] <- ::GameFeatureEventHandler().jinit_GameFeatureEventHandler_0();
        }
        return ::jstatic["GameFeatureEventHandler.gameKeyEventHandler"];
    }
    function staticSet_gameKeyEventHandler(value) {
        ::jstatic["GameFeatureEventHandler.gameKeyEventHandler"] <- value;
        return value;
    };
    

    function jinit_GameFeatureEventHandler_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_GameFeatureEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::GameFeatureEventHandler.staticGet_gameKeyEventHandler();
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local gameFeatureListenerInterface = (eventListenerInterface);
        gameFeatureListenerInterface.onGameFeatureChange_1(eventObject);
    }
}



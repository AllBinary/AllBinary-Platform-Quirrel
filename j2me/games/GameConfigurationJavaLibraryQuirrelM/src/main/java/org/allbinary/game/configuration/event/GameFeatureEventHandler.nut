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
    static jclinitstate = [0, "GameFeatureEventHandler"];

    function initFields_GameFeatureEventHandler() {
    }
    function staticGet_gameKeyEventHandler() {
        if (::GameFeatureEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::GameFeatureEventHandler);
            if (!("GameFeatureEventHandler.gameKeyEventHandler" in ::jstatic)) {
                ::jstatic["GameFeatureEventHandler.gameKeyEventHandler"] <- null;
                ::jstatic["GameFeatureEventHandler.gameKeyEventHandler"] <- ::GameFeatureEventHandler().jinit_GameFeatureEventHandler_0();
            }
        }
        return ::jstatic["GameFeatureEventHandler.gameKeyEventHandler"];
    }
    function staticSet_gameKeyEventHandler(value) {
        if (::GameFeatureEventHandler.jclinitstate[0] != 3) ::jclinit(::GameFeatureEventHandler);
        ::jstatic["GameFeatureEventHandler.gameKeyEventHandler"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameFeatureEventHandler, ["gameKeyEventHandler"]);
    }
    

    function jinit_GameFeatureEventHandler_0() {
        if (::GameFeatureEventHandler.jclinitstate[0] != 3) ::jclinit(::GameFeatureEventHandler);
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



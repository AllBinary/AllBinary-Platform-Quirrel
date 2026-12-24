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

::GameMidletEventHandler <- class(::BasicEventHandler) {
    static jclassname = "GameMidletEventHandler";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameMidletEventHandler"];

    function initFields_GameMidletEventHandler() {
    }
    function staticGet_gameKeyEventHandler() {
        if (::GameMidletEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::GameMidletEventHandler);
            if (!("GameMidletEventHandler.gameKeyEventHandler" in ::jstatic)) {
                ::jstatic["GameMidletEventHandler.gameKeyEventHandler"] <- null;
                ::jstatic["GameMidletEventHandler.gameKeyEventHandler"] <- ::GameMidletEventHandler().jinit_GameMidletEventHandler_0();
            }
        }
        return ::jstatic["GameMidletEventHandler.gameKeyEventHandler"];
    }
    function staticSet_gameKeyEventHandler(value) {
        if (::GameMidletEventHandler.jclinitstate[0] != 3) ::jclinit(::GameMidletEventHandler);
        ::jstatic["GameMidletEventHandler.gameKeyEventHandler"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameMidletEventHandler, ["gameKeyEventHandler"]);
    }
    

    function jinit_GameMidletEventHandler_0() {
        if (::GameMidletEventHandler.jclinitstate[0] != 3) ::jclinit(::GameMidletEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_GameMidletEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::GameMidletEventHandler.staticGet_gameKeyEventHandler();
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local gameMidletEventListener = eventListenerInterface;
        gameMidletEventListener.onGameEnd_1(eventObject);
    }
}



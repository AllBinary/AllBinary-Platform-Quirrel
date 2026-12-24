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
// package org.allbinary.game

::GameStrings <- class(::JObject) {
    static jclassname = "GameStrings";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameStrings"];
    PROCESS_TICK = null;
    ON_GAME_INITIALIZED = null;
    UPDATESURFACE = null;
    ON_SET_DISPLAYABLE = null;
    UNPAUSE = null;
    TOGGLE_MENU = null;
    SET_GAME_OVER = null;
    GAME_STATE = null;
    SET_GAME_STATE = null;
    STOP_GAME_CANVAS_RUNNABLE_INTERFACE = null;

    function initFields_GameStrings() {
        this.PROCESS_TICK = "processTick";
        this.ON_GAME_INITIALIZED = "onGameInitialized";
        this.UPDATESURFACE = "updateSurface";
        this.ON_SET_DISPLAYABLE = "onSetDisplayable";
        this.UNPAUSE = "unPause";
        this.TOGGLE_MENU = "toggleMenu";
        this.SET_GAME_OVER = "setGameOver";
        this.GAME_STATE = "Game State: ";
        this.SET_GAME_STATE = "setGameState";
        this.STOP_GAME_CANVAS_RUNNABLE_INTERFACE = "stopGameCanvasRunnableInterface";
    }

    function jinit_GameStrings_0() {
        if (::GameStrings.jclinitstate[0] != 3) ::jclinit(::GameStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameStrings();
        return this;
    }
    function staticGet_instance() {
        if (::GameStrings.jclinitstate[0] != 3) {
            ::jclinit(::GameStrings);
            if (!("GameStrings.instance" in ::jstatic)) {
                ::jstatic["GameStrings.instance"] <- null;
                ::jstatic["GameStrings.instance"] <- ::GameStrings().jinit_GameStrings_0();
            }
        }
        return ::jstatic["GameStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::GameStrings.jclinitstate[0] != 3) ::jclinit(::GameStrings);
        ::jstatic["GameStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameStrings.staticGet_instance();
    }
}



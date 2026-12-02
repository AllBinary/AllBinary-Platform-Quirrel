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

::IntermissionFactory <- class(::JObject) {
    static jclassname = "IntermissionFactory";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";
    START_LEVEL_INTERMISSION_GAME_STATE = null;
    WAIT_LEVEL_INTERMISSION_GAME_STATE = null;
    SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = null;
    SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = null;

    function initFields_IntermissionFactory() {
        this.START_LEVEL_INTERMISSION_GAME_STATE = ::GameStateFactory.getInstance_0().createGameState_1("START_LEVEL_INTERMISSION_GAME_STATE");
        this.WAIT_LEVEL_INTERMISSION_GAME_STATE = ::GameStateFactory.getInstance_0().createGameState_1("WAIT_LEVEL_INTERMISSION_GAME_STATE");
        this.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = ::GameStateFactory.getInstance_0().createGameState_1("SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE");
        this.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = ::GameStateFactory.getInstance_0().createGameState_1("SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE");
    }

    function jinit_IntermissionFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_IntermissionFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("IntermissionFactory.instance" in ::jstatic)) {
            ::jstatic["IntermissionFactory.instance"] <- null;
            ::jstatic["IntermissionFactory.instance"] <- ::IntermissionFactory().jinit_IntermissionFactory_0();
        }
        return ::jstatic["IntermissionFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["IntermissionFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::IntermissionFactory.staticGet_instance();
    }
}



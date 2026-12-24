/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.state

::RaceGameStateFactory <- class(::JObject) {
    static jclassname = "RaceGameStateFactory";
    static jpackage = "org.allbinary.game.state";
    static jinterfaces = " ";
    static jclinitstate = [0, "RaceGameStateFactory"];
    START_GAME_STATE = null;
    YELLOW_LIGHT_GAME_STATE = null;
    RED_LIGHT_GAME_STATE = null;

    function initFields_RaceGameStateFactory() {
        this.START_GAME_STATE = ::GameStateFactory.getInstance_0().createGameState_1("START_GAME_STATE");
        this.YELLOW_LIGHT_GAME_STATE = ::GameStateFactory.getInstance_0().createGameState_1("YELLOW_LIGHT_GAME_STATE");
        this.RED_LIGHT_GAME_STATE = ::GameStateFactory.getInstance_0().createGameState_1("RED_LIGHT_GAME_STATE");
    }

    function jinit_RaceGameStateFactory_0() {
        if (::RaceGameStateFactory.jclinitstate[0] != 3) ::jclinit(::RaceGameStateFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RaceGameStateFactory();
        return this;
    }
    function staticGet_instance() {
        if (::RaceGameStateFactory.jclinitstate[0] != 3) {
            ::jclinit(::RaceGameStateFactory);
            if (!("RaceGameStateFactory.instance" in ::jstatic)) {
                ::jstatic["RaceGameStateFactory.instance"] <- null;
                ::jstatic["RaceGameStateFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["RaceGameStateFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::RaceGameStateFactory.jclinitstate[0] != 3) ::jclinit(::RaceGameStateFactory);
        ::jstatic["RaceGameStateFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RaceGameStateFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::RaceGameStateFactory.jclinitstate[0] != 3) ::jclinit(::RaceGameStateFactory);
        if ((::RaceGameStateFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::RaceGameStateFactory.staticSet_instance(::RaceGameStateFactory().jinit_RaceGameStateFactory_0());
        }
        return ::RaceGameStateFactory.staticGet_instance();
    }
}



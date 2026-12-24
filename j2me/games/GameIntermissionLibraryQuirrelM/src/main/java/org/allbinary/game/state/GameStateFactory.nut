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
// package org.allbinary.game.state

::GameStateFactory <- class(::JObject) {
    static jclassname = "GameStateFactory";
    static jpackage = "org.allbinary.game.state";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameStateFactory"];
    index = 0;
    NO_GAME_STATE = null;
    PLAYING_GAME_STATE = null;
    SHOW_END_RESULT_GAME_STATE = null;
    SHOW_HIGH_SCORE_GAME_STATE = null;

    function initFields_GameStateFactory() {
        this.index = 0;
        this.NO_GAME_STATE = this.createGameState_1("NO_GAME_STATE");
        this.PLAYING_GAME_STATE = this.createGameState_1("PLAYING_GAME_STATE");
        this.SHOW_END_RESULT_GAME_STATE = this.createGameState_1("SHOW_END_RESULT_GAME_STATE");
        this.SHOW_HIGH_SCORE_GAME_STATE = this.createGameState_1("SHOW_HIGH_SCORE_GAME_STATE");
    }
    function staticGet_instance() {
        if (::GameStateFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameStateFactory);
            if (!("GameStateFactory.instance" in ::jstatic)) {
                ::jstatic["GameStateFactory.instance"] <- null;
                ::jstatic["GameStateFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GameStateFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameStateFactory.jclinitstate[0] != 3) ::jclinit(::GameStateFactory);
        ::jstatic["GameStateFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameStateFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GameStateFactory.jclinitstate[0] != 3) ::jclinit(::GameStateFactory);
        if ((::GameStateFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GameStateFactory.staticSet_instance(::GameStateFactory().jinit_GameStateFactory_0());
        }
        return ::GameStateFactory.staticGet_instance();
    }
    

    function jinit_GameStateFactory_0() {
        if (::GameStateFactory.jclinitstate[0] != 3) ::jclinit(::GameStateFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameStateFactory();
        return this;
    }
    

    function createGameState_1(name) {
        return ::GameState().jinit_GameState_2(name, (this.index++ == 2147483647 ? (this.index -= 4294967296) + 4294967295 : this.index - 1));
    }
}



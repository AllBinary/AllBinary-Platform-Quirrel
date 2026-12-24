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

::BasicHighScoresGameInfoFactory <- class(::JObject) {
    static jclassname = "BasicHighScoresGameInfoFactory";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicHighScoresGameInfoFactory"];
    MULTI_PLAYER_SERVER = null;
    SINGLE_PLAYER_SERVER = null;

    function initFields_BasicHighScoresGameInfoFactory() {
        this.MULTI_PLAYER_SERVER = ::GameInfo().jinit_GameInfo_5(::GameTypeFactory.getInstance_0().MULTI_PLAYER, ::GameMode.staticGet_SERVER(), ::PlayerTypesFactory.getInstance_0().PLAYER_TYPE_ONE, 0, 0);
        this.SINGLE_PLAYER_SERVER = ::GameInfo().jinit_GameInfo_5(::GameTypeFactory.getInstance_0().SINGLE_PLAYER, ::GameMode.staticGet_SERVER(), ::PlayerTypesFactory.getInstance_0().PLAYER_TYPE_ONE, 0, 0);
    }

    function jinit_BasicHighScoresGameInfoFactory_0() {
        if (::BasicHighScoresGameInfoFactory.jclinitstate[0] != 3) ::jclinit(::BasicHighScoresGameInfoFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicHighScoresGameInfoFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::BasicHighScoresGameInfoFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicHighScoresGameInfoFactory);
            if (!("BasicHighScoresGameInfoFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["BasicHighScoresGameInfoFactory.SINGLETON"] <- null;
                ::jstatic["BasicHighScoresGameInfoFactory.SINGLETON"] <- ::BasicHighScoresGameInfoFactory().jinit_BasicHighScoresGameInfoFactory_0();
            }
        }
        return ::jstatic["BasicHighScoresGameInfoFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::BasicHighScoresGameInfoFactory.jclinitstate[0] != 3) ::jclinit(::BasicHighScoresGameInfoFactory);
        ::jstatic["BasicHighScoresGameInfoFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicHighScoresGameInfoFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::BasicHighScoresGameInfoFactory.staticGet_SINGLETON();
    }
}



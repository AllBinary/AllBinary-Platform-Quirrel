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

::PlayerTypesFactory <- class(::JObject) {
    static jclassname = "PlayerTypesFactory";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";
    static jclinitstate = [0, "PlayerTypesFactory"];
    PLAYER_TYPE_ONE = null;
    PLAYER_TYPE_TWO = null;
    PLAYER_TYPE_THREE = null;

    function initFields_PlayerTypesFactory() {
        this.PLAYER_TYPE_ONE = ::PlayerType().jinit_PlayerType_2("Player Type One", 0);
        this.PLAYER_TYPE_TWO = ::PlayerType().jinit_PlayerType_2("Player Type Two", 1);
        this.PLAYER_TYPE_THREE = ::PlayerType().jinit_PlayerType_2("Player Type Three", 2);
    }

    function jinit_PlayerTypesFactory_0() {
        if (::PlayerTypesFactory.jclinitstate[0] != 3) ::jclinit(::PlayerTypesFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlayerTypesFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::PlayerTypesFactory.jclinitstate[0] != 3) {
            ::jclinit(::PlayerTypesFactory);
            if (!("PlayerTypesFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["PlayerTypesFactory.SINGLETON"] <- null;
                ::jstatic["PlayerTypesFactory.SINGLETON"] <- ::PlayerTypesFactory().jinit_PlayerTypesFactory_0();
            }
        }
        return ::jstatic["PlayerTypesFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::PlayerTypesFactory.jclinitstate[0] != 3) ::jclinit(::PlayerTypesFactory);
        ::jstatic["PlayerTypesFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PlayerTypesFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::PlayerTypesFactory.staticGet_SINGLETON();
    }
}



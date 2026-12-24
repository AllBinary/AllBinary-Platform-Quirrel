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

::GameTypeFactory <- class(::JObject) {
    static jclassname = "GameTypeFactory";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameTypeFactory"];
    NULL_GAME_TYPE_ARRAY = null;
    NONE = null;
    SINGLE_PLAYER = null;
    MULTI_PLAYER = null;
    BOT = null;

    function initFields_GameTypeFactory() {
        this.NULL_GAME_TYPE_ARRAY = ::jnewarray(0, null);
        this.NONE = ::GameType().jinit_GameType_1(::StringUtil.getInstance_0().NULL_STRING);
        this.SINGLE_PLAYER = ::GameType().jinit_GameType_1("Single Player");
        this.MULTI_PLAYER = ::GameType().jinit_GameType_1("Multi Player");
        this.BOT = ::GameType().jinit_GameType_1("Artificial Player");
    }

    function jinit_GameTypeFactory_0() {
        if (::GameTypeFactory.jclinitstate[0] != 3) ::jclinit(::GameTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GameTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameTypeFactory);
            if (!("GameTypeFactory.instance" in ::jstatic)) {
                ::jstatic["GameTypeFactory.instance"] <- null;
                ::jstatic["GameTypeFactory.instance"] <- ::GameTypeFactory().jinit_GameTypeFactory_0();
            }
        }
        return ::jstatic["GameTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameTypeFactory.jclinitstate[0] != 3) ::jclinit(::GameTypeFactory);
        ::jstatic["GameTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameTypeFactory.staticGet_instance();
    }
}



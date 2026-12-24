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
// package org.allbinary.game.input

::GameKeyMappingFactory <- class(::JObject) {
    static jclassname = "GameKeyMappingFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameKeyMappingFactory"];
    intKeyToGameKey = null;

    function initFields_GameKeyMappingFactory() {
        this.intKeyToGameKey = ::jnewarray(::InputFactory.getInstance_0().MAX, null);
    }
    function staticGet_instance() {
        if (::GameKeyMappingFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameKeyMappingFactory);
            if (!("GameKeyMappingFactory.instance" in ::jstatic)) {
                ::jstatic["GameKeyMappingFactory.instance"] <- null;
                ::jstatic["GameKeyMappingFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GameKeyMappingFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameKeyMappingFactory.jclinitstate[0] != 3) ::jclinit(::GameKeyMappingFactory);
        ::jstatic["GameKeyMappingFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameKeyMappingFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GameKeyMappingFactory.jclinitstate[0] != 3) ::jclinit(::GameKeyMappingFactory);
        if ((::GameKeyMappingFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GameKeyMappingFactory.staticSet_instance(::GameKeyMappingFactory().jinit_GameKeyMappingFactory_0());
        }
        return ::GameKeyMappingFactory.staticGet_instance();
    }
    

    function jinit_GameKeyMappingFactory_0() {
        if (::GameKeyMappingFactory.jclinitstate[0] != 3) ::jclinit(::GameKeyMappingFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameKeyMappingFactory();
        local gameKeyFactory = ::GameKeyFactory.getInstance_0();
        this.setGameKey_1(gameKeyFactory.NONE);
        this.setGameKey_1(gameKeyFactory.UP);
        this.setGameKey_1(gameKeyFactory.DOWN);
        this.setGameKey_1(gameKeyFactory.LEFT);
        this.setGameKey_1(gameKeyFactory.RIGHT);
        this.setGameKey_1(gameKeyFactory.KEY_POUND);
        this.setGameKey_1(gameKeyFactory.KEY_STAR);
        this.setGameKey_1(gameKeyFactory.KEY_NUM0);
        this.setGameKey_1(gameKeyFactory.KEY_NUM1);
        this.setGameKey_1(gameKeyFactory.KEY_NUM2);
        this.setGameKey_1(gameKeyFactory.KEY_NUM3);
        this.setGameKey_1(gameKeyFactory.KEY_NUM4);
        this.setGameKey_1(gameKeyFactory.KEY_NUM5);
        this.setGameKey_1(gameKeyFactory.KEY_NUM6);
        this.setGameKey_1(gameKeyFactory.KEY_NUM7);
        this.setGameKey_1(gameKeyFactory.KEY_NUM8);
        this.setGameKey_1(gameKeyFactory.KEY_NUM9);
        this.setGameKey_1(gameKeyFactory.GAME_A);
        this.setGameKey_1(gameKeyFactory.GAME_B);
        this.setGameKey_1(gameKeyFactory.GAME_C);
        this.setGameKey_1(gameKeyFactory.GAME_D);
        this.setGameKey_1(gameKeyFactory.FIRE);
        this.setGameKey_1(gameKeyFactory.LEVEL_DOWN);
        this.setGameKey_1(gameKeyFactory.LEVEL_UP);
        return this;
    }
    

    function getGameKey_1(key) {
        return this.intKeyToGameKey[key];
    }
    

    function setGameKey_1(gameKey) {
        this.intKeyToGameKey[gameKey.getId_0()] = gameKey;
    }
}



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

::GameKeyFactory <- class(::JObject) {
    static jclassname = "GameKeyFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameKeyFactory"];
    NONE = null;
    UP = null;
    DOWN = null;
    LEFT = null;
    RIGHT = null;
    KEY_POUND = null;
    KEY_STAR = null;
    KEY_NUM0 = null;
    KEY_NUM1 = null;
    KEY_NUM2 = null;
    KEY_NUM3 = null;
    KEY_NUM4 = null;
    KEY_NUM5 = null;
    KEY_NUM6 = null;
    KEY_NUM7 = null;
    KEY_NUM8 = null;
    KEY_NUM9 = null;
    GAME_A = null;
    GAME_B = null;
    GAME_C = null;
    GAME_D = null;
    FIRE = null;
    LEVEL_DOWN = null;
    LEVEL_UP = null;

    function initFields_GameKeyFactory() {
        this.NONE = ::GameKey().jinit_GameKey_2(::jint(::InputFactory.getInstance_0().MAX - 1), "None");
        this.UP = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_UP(), ::CommonPhoneStrings.getInstance_0().UP);
        this.DOWN = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_DOWN(), ::CommonPhoneStrings.getInstance_0().DOWN);
        this.LEFT = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_LEFT(), ::CommonPhoneStrings.getInstance_0().LEFT);
        this.RIGHT = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_RIGHT(), ::CommonPhoneStrings.getInstance_0().RIGHT);
        this.KEY_POUND = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_KEY_POUND(), "POUND");
        this.KEY_STAR = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_KEY_STAR(), "STAR");
        this.KEY_NUM0 = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_KEY_NUM0(), ::CommonPhoneStrings.getInstance_0().ZERO);
        this.KEY_NUM1 = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_KEY_NUM1(), ::CommonPhoneStrings.getInstance_0().ONE);
        this.KEY_NUM2 = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_KEY_NUM2(), ::CommonPhoneStrings.getInstance_0().TWO);
        this.KEY_NUM3 = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_KEY_NUM3(), ::CommonPhoneStrings.getInstance_0().THREE);
        this.KEY_NUM4 = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_KEY_NUM4(), ::CommonPhoneStrings.getInstance_0().FOUR);
        this.KEY_NUM5 = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_KEY_NUM5(), ::CommonPhoneStrings.getInstance_0().FIVE);
        this.KEY_NUM6 = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_KEY_NUM6(), ::CommonPhoneStrings.getInstance_0().SIX);
        this.KEY_NUM7 = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_KEY_NUM7(), ::CommonPhoneStrings.getInstance_0().SEVEN);
        this.KEY_NUM8 = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_KEY_NUM8(), ::CommonPhoneStrings.getInstance_0().EIGHT);
        this.KEY_NUM9 = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_KEY_NUM9(), ::CommonPhoneStrings.getInstance_0().NINE);
        this.GAME_A = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_GAME_A(), "Game A");
        this.GAME_B = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_GAME_B(), "Game B");
        this.GAME_C = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_GAME_C(), "Game C");
        this.GAME_D = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_GAME_D(), "Game D");
        this.FIRE = ::GameKey().jinit_GameKey_2(::Canvas.staticGet_FIRE(), ::CommonPhoneStrings.getInstance_0().FIRE);
        this.LEVEL_DOWN = ::GameKey().jinit_GameKey_2((::Canvas.staticGet_KEY_NUM9() + 1), "Cheat Level Up");
        this.LEVEL_UP = ::GameKey().jinit_GameKey_2((::Canvas.staticGet_KEY_NUM9() + 2), "Cheat Level Down");
    }

    function jinit_GameKeyFactory_0() {
        if (::GameKeyFactory.jclinitstate[0] != 3) ::jclinit(::GameKeyFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameKeyFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GameKeyFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameKeyFactory);
            if (!("GameKeyFactory.instance" in ::jstatic)) {
                ::jstatic["GameKeyFactory.instance"] <- null;
                ::jstatic["GameKeyFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GameKeyFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameKeyFactory.jclinitstate[0] != 3) ::jclinit(::GameKeyFactory);
        ::jstatic["GameKeyFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameKeyFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GameKeyFactory.jclinitstate[0] != 3) ::jclinit(::GameKeyFactory);
        if ((::GameKeyFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GameKeyFactory.staticSet_instance(::GameKeyFactory().jinit_GameKeyFactory_0());
        }
        return ::GameKeyFactory.staticGet_instance();
    }
}



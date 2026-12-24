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

::GameKey <- class(::Input) {
    static jclassname = "GameKey";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameKey"];

    function initFields_GameKey() {
    }
    function staticGet_NULL_GAME_KEY() {
        if (::GameKey.jclinitstate[0] != 3) {
            ::jclinit(::GameKey);
            if (!("GameKey.NULL_GAME_KEY" in ::jstatic)) {
                ::jstatic["GameKey.NULL_GAME_KEY"] <- null;
                ::jstatic["GameKey.NULL_GAME_KEY"] <- ::GameKey().jinit_GameKey_2(::jint(-1), ::StringUtil.getInstance_0().NULL_STRING);
            }
        }
        return ::jstatic["GameKey.NULL_GAME_KEY"];
    }
    function staticSet_NULL_GAME_KEY(value) {
        if (::GameKey.jclinitstate[0] != 3) ::jclinit(::GameKey);
        ::jstatic["GameKey.NULL_GAME_KEY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameKey, ["NULL_GAME_KEY"]);
    }
    

    function jinit_GameKey_2(key, name) {
        if (::GameKey.jclinitstate[0] != 3) ::jclinit(::GameKey);
        ::Input.jinit_Input_2.call(this, key, name);
        this.initFields_GameKey();
        return this;
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1("GameKey ").append_1(::Input.toString_0.call(this)), "toString_0");
    }
}



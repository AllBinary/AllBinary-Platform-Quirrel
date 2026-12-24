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

::GameMode <- class(::JObject) {
    static jclassname = "GameMode";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameMode"];
    name = null;

    function initFields_GameMode() {
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    function staticGet_NONE() {
        if (::GameMode.jclinitstate[0] != 3) {
            ::jclinit(::GameMode);
            if (!("GameMode.NONE" in ::jstatic)) {
                ::jstatic["GameMode.NONE"] <- null;
                ::jstatic["GameMode.NONE"] <- ::GameMode().jinit_GameMode_1(::StringUtil.getInstance_0().NULL_STRING);
            }
        }
        return ::jstatic["GameMode.NONE"];
    }
    function staticSet_NONE(value) {
        if (::GameMode.jclinitstate[0] != 3) ::jclinit(::GameMode);
        ::jstatic["GameMode.NONE"] <- value;
        return value;
    };
    function staticGet_SERVER() {
        if (::GameMode.jclinitstate[0] != 3) {
            ::jclinit(::GameMode);
            if (!("GameMode.SERVER" in ::jstatic)) {
                ::jstatic["GameMode.SERVER"] <- null;
                ::jstatic["GameMode.SERVER"] <- ::GameMode().jinit_GameMode_1("Server");
            }
        }
        return ::jstatic["GameMode.SERVER"];
    }
    function staticSet_SERVER(value) {
        if (::GameMode.jclinitstate[0] != 3) ::jclinit(::GameMode);
        ::jstatic["GameMode.SERVER"] <- value;
        return value;
    };
    function staticGet_CLIENT() {
        if (::GameMode.jclinitstate[0] != 3) {
            ::jclinit(::GameMode);
            if (!("GameMode.CLIENT" in ::jstatic)) {
                ::jstatic["GameMode.CLIENT"] <- null;
                ::jstatic["GameMode.CLIENT"] <- ::GameMode().jinit_GameMode_1("Client");
            }
        }
        return ::jstatic["GameMode.CLIENT"];
    }
    function staticSet_CLIENT(value) {
        if (::GameMode.jclinitstate[0] != 3) ::jclinit(::GameMode);
        ::jstatic["GameMode.CLIENT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameMode, ["NONE", "SERVER", "CLIENT"]);
    }
    

    function jinit_GameMode_1(name) {
        if (::GameMode.jclinitstate[0] != 3) ::jclinit(::GameMode);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameMode();
        this.setName_1(name);
        return this;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function toString_0() {
        return this.getName_0();
    }
}



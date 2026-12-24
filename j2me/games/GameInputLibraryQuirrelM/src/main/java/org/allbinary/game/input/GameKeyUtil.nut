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

::GameKeyUtil <- class(::JObject) {
    static jclassname = "GameKeyUtil";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameKeyUtil"];

    function initFields_GameKeyUtil() {
    }

    function jinit_GameKeyUtil_0() {
        if (::GameKeyUtil.jclinitstate[0] != 3) ::jclinit(::GameKeyUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameKeyUtil();
        return this;
    }
    function staticGet_instance() {
        if (::GameKeyUtil.jclinitstate[0] != 3) {
            ::jclinit(::GameKeyUtil);
            if (!("GameKeyUtil.instance" in ::jstatic)) {
                ::jstatic["GameKeyUtil.instance"] <- null;
                ::jstatic["GameKeyUtil.instance"] <- ::GameKeyUtil().jinit_GameKeyUtil_0();
            }
        }
        return ::jstatic["GameKeyUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GameKeyUtil.jclinitstate[0] != 3) ::jclinit(::GameKeyUtil);
        ::jstatic["GameKeyUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameKeyUtil, ["instance"]);
    }
    

    function isDirectionKey_1(key) {
        if (((((key == ::Canvas.staticGet_UP()) || (key == ::Canvas.staticGet_DOWN())) || (key == ::Canvas.staticGet_LEFT())) || (key == ::Canvas.staticGet_RIGHT()))) {
            return true;
        } else {
            return false;
        }
    }
    

    function getInstance_0() {
        return ::GameKeyUtil.staticGet_instance();
    }
}



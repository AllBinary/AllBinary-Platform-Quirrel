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

::NullIntermissionEnableListener <- class(::JObject) {
    static jclassname = "NullIntermissionEnableListener";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " IntermissionEnableListenerInterface ";
    static jclinitstate = [0, "NullIntermissionEnableListener"];

    function initFields_NullIntermissionEnableListener() {
    }
    function staticGet_SINGLETON() {
        if (::NullIntermissionEnableListener.jclinitstate[0] != 3) {
            ::jclinit(::NullIntermissionEnableListener);
            if (!("NullIntermissionEnableListener.SINGLETON" in ::jstatic)) {
                ::jstatic["NullIntermissionEnableListener.SINGLETON"] <- null;
                ::jstatic["NullIntermissionEnableListener.SINGLETON"] <- ::NullIntermissionEnableListener().jinit_NullIntermissionEnableListener_0();
            }
        }
        return ::jstatic["NullIntermissionEnableListener.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::NullIntermissionEnableListener.jclinitstate[0] != 3) ::jclinit(::NullIntermissionEnableListener);
        ::jstatic["NullIntermissionEnableListener.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullIntermissionEnableListener, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::NullIntermissionEnableListener.staticGet_SINGLETON();
    }
    

    function jinit_NullIntermissionEnableListener_0() {
        if (::NullIntermissionEnableListener.jclinitstate[0] != 3) ::jclinit(::NullIntermissionEnableListener);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullIntermissionEnableListener();
        return this;
    }
    

    function notifyIntermission_1(enable) {
    }
}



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

::NoPlayerGameInput <- class(::PlayerGameInput) {
    static jclassname = "NoPlayerGameInput";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "NoPlayerGameInput"];

    function initFields_NoPlayerGameInput() {
    }
    function staticGet_SINGLETON() {
        if (::NoPlayerGameInput.jclinitstate[0] != 3) {
            ::jclinit(::NoPlayerGameInput);
            if (!("NoPlayerGameInput.SINGLETON" in ::jstatic)) {
                ::jstatic["NoPlayerGameInput.SINGLETON"] <- null;
                ::jstatic["NoPlayerGameInput.SINGLETON"] <- ::NoPlayerGameInput().jinit_NoPlayerGameInput_0();
            }
        }
        return ::jstatic["NoPlayerGameInput.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::NoPlayerGameInput.jclinitstate[0] != 3) ::jclinit(::NoPlayerGameInput);
        ::jstatic["NoPlayerGameInput.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoPlayerGameInput, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::NoPlayerGameInput.staticGet_SINGLETON();
    }
    

    function jinit_NoPlayerGameInput_0() {
        if (::NoPlayerGameInput.jclinitstate[0] != 3) ::jclinit(::NoPlayerGameInput);
        ::PlayerGameInput.jinit_PlayerGameInput_3.call(this, ::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0(), ::jint(-1));
        this.initFields_NoPlayerGameInput();
        return this;
    }
    

    function onDownGameKeyEvent_1(gameKeyEvent) {
    }
    

    function onUpGameKeyEvent_1(gameKeyEvent) {
    }
}



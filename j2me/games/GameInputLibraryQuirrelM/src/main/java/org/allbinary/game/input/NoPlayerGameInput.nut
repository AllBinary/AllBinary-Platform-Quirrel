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

    function initFields_NoPlayerGameInput() {
    }
    function staticGet_SINGLETON() {
        if (!("NoPlayerGameInput.SINGLETON" in ::jstatic)) {
            ::jstatic["NoPlayerGameInput.SINGLETON"] <- null;
            ::jstatic["NoPlayerGameInput.SINGLETON"] <- ::NoPlayerGameInput().jinit_NoPlayerGameInput_0();
        }
        return ::jstatic["NoPlayerGameInput.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        ::jstatic["NoPlayerGameInput.SINGLETON"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::NoPlayerGameInput.staticGet_SINGLETON();
    }
    

    function jinit_NoPlayerGameInput_0() {
        ::PlayerGameInput.jinit_PlayerGameInput_3.call(this, ::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0(), ::jint(-1));
        this.initFields_NoPlayerGameInput();
        return this;
    }
    

    function onDownGameKeyEvent_1(gameKeyEvent) {
    }
    

    function onUpGameKeyEvent_1(gameKeyEvent) {
    }
}



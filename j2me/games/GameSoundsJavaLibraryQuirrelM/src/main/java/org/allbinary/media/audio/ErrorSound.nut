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
// package org.allbinary.media.audio

::ErrorSound <- class(::CompositeSound) {
    static jclassname = "ErrorSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_ErrorSound() {
    }
    function staticGet_soundInterface() {
        if (!("ErrorSound.soundInterface" in ::jstatic)) {
            ::jstatic["ErrorSound.soundInterface"] <- null;
            ::jstatic["ErrorSound.soundInterface"] <- ::ErrorSound().jinit_ErrorSound_0();
        }
        return ::jstatic["ErrorSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        ::jstatic["ErrorSound.soundInterface"] <- value;
        return value;
    };
    

    function jinit_ErrorSound_0() {
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/error.wav");
        this.initFields_ErrorSound();
        return this;
    }
    

    function getInstance_0() {
        return ::ErrorSound.staticGet_soundInterface();
    }
}



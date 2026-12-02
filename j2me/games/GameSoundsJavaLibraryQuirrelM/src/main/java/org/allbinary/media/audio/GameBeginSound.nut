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

//Use 8hz16bitmono for most J2ME
::GameBeginSound <- class(::CompositeSound) {
    static jclassname = "GameBeginSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_GameBeginSound() {
    }
    function staticGet_soundInterface() {
        if (!("GameBeginSound.soundInterface" in ::jstatic)) {
            ::jstatic["GameBeginSound.soundInterface"] <- null;
            ::jstatic["GameBeginSound.soundInterface"] <- ::GameBeginSound().jinit_GameBeginSound_0();
        }
        return ::jstatic["GameBeginSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        ::jstatic["GameBeginSound.soundInterface"] <- value;
        return value;
    };
    

    function jinit_GameBeginSound_0() {
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/begin.wav");
        this.initFields_GameBeginSound();
        return this;
    }
    

    function getInstance_0() {
        return ::GameBeginSound.staticGet_soundInterface();
    }
}



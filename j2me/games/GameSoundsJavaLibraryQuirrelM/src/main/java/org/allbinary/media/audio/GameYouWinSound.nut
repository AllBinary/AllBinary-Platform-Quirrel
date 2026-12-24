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
::GameYouWinSound <- class(::CompositeSound) {
    static jclassname = "GameYouWinSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameYouWinSound"];

    function initFields_GameYouWinSound() {
    }
    function staticGet_soundInterface() {
        if (::GameYouWinSound.jclinitstate[0] != 3) {
            ::jclinit(::GameYouWinSound);
            if (!("GameYouWinSound.soundInterface" in ::jstatic)) {
                ::jstatic["GameYouWinSound.soundInterface"] <- null;
                ::jstatic["GameYouWinSound.soundInterface"] <- ::GameYouWinSound().jinit_GameYouWinSound_0();
            }
        }
        return ::jstatic["GameYouWinSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::GameYouWinSound.jclinitstate[0] != 3) ::jclinit(::GameYouWinSound);
        ::jstatic["GameYouWinSound.soundInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameYouWinSound, ["soundInterface"]);
    }
    

    function jinit_GameYouWinSound_0() {
        if (::GameYouWinSound.jclinitstate[0] != 3) ::jclinit(::GameYouWinSound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/youwin.wav");
        this.initFields_GameYouWinSound();
        return this;
    }
    

    function getInstance_0() {
        return ::GameYouWinSound.staticGet_soundInterface();
    }
}



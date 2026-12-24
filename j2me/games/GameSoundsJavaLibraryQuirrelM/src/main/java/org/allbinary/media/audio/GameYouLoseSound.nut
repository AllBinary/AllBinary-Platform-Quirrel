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
::GameYouLoseSound <- class(::CompositeSound) {
    static jclassname = "GameYouLoseSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameYouLoseSound"];

    function initFields_GameYouLoseSound() {
    }
    function staticGet_soundInterface() {
        if (::GameYouLoseSound.jclinitstate[0] != 3) {
            ::jclinit(::GameYouLoseSound);
            if (!("GameYouLoseSound.soundInterface" in ::jstatic)) {
                ::jstatic["GameYouLoseSound.soundInterface"] <- null;
                ::jstatic["GameYouLoseSound.soundInterface"] <- ::GameYouLoseSound().jinit_GameYouLoseSound_0();
            }
        }
        return ::jstatic["GameYouLoseSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::GameYouLoseSound.jclinitstate[0] != 3) ::jclinit(::GameYouLoseSound);
        ::jstatic["GameYouLoseSound.soundInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameYouLoseSound, ["soundInterface"]);
    }
    

    function jinit_GameYouLoseSound_0() {
        if (::GameYouLoseSound.jclinitstate[0] != 3) ::jclinit(::GameYouLoseSound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/youlose.wav");
        this.initFields_GameYouLoseSound();
        return this;
    }
    

    function getInstance_0() {
        return ::GameYouLoseSound.staticGet_soundInterface();
    }
}



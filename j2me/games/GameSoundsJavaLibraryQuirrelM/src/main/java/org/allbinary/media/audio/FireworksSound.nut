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
::FireworksSound <- class(::CompositeSound) {
    static jclassname = "FireworksSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_FireworksSound() {
    }
    function staticGet_soundInterface() {
        if (!("FireworksSound.soundInterface" in ::jstatic)) {
            ::jstatic["FireworksSound.soundInterface"] <- null;
            ::jstatic["FireworksSound.soundInterface"] <- ::FireworksSound().jinit_FireworksSound_0();
        }
        return ::jstatic["FireworksSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        ::jstatic["FireworksSound.soundInterface"] <- value;
        return value;
    };
    

    function jinit_FireworksSound_0() {
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/fireworks.wav");
        this.initFields_FireworksSound();
        return this;
    }
    

    function getInstance_0() {
        return ::FireworksSound.staticGet_soundInterface();
    }
}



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
::SelectSound <- class(::CompositeSound) {
    static jclassname = "SelectSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_SelectSound() {
    }
    function staticGet_soundInterface() {
        if (!("SelectSound.soundInterface" in ::jstatic)) {
            ::jstatic["SelectSound.soundInterface"] <- null;
            ::jstatic["SelectSound.soundInterface"] <- ::SelectSound().jinit_SelectSound_0();
        }
        return ::jstatic["SelectSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        ::jstatic["SelectSound.soundInterface"] <- value;
        return value;
    };
    

    function jinit_SelectSound_0() {
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/select.wav");
        this.initFields_SelectSound();
        return this;
    }
    

    function getInstance_0() {
        return ::SelectSound.staticGet_soundInterface();
    }
}



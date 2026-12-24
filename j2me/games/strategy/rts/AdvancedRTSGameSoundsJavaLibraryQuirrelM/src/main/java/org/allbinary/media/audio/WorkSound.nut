/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio

::WorkSound <- class(::CompositeSound) {
    static jclassname = "WorkSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "WorkSound"];

    function initFields_WorkSound() {
    }
    function staticGet_soundInterface() {
        if (::WorkSound.jclinitstate[0] != 3) {
            ::jclinit(::WorkSound);
            if (!("WorkSound.soundInterface" in ::jstatic)) {
                ::jstatic["WorkSound.soundInterface"] <- null;
                ::jstatic["WorkSound.soundInterface"] <- ::WorkSound().jinit_WorkSound_0();
            }
        }
        return ::jstatic["WorkSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::WorkSound.jclinitstate[0] != 3) ::jclinit(::WorkSound);
        ::jstatic["WorkSound.soundInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WorkSound, ["soundInterface"]);
    }
    

    function jinit_WorkSound_0() {
        if (::WorkSound.jclinitstate[0] != 3) ::jclinit(::WorkSound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/work.wav");
        this.initFields_WorkSound();
        return this;
    }
    

    function getInstance_0() {
        return ::WorkSound.staticGet_soundInterface();
    }
}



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

::DowngradeSound <- class(::CompositeSound) {
    static jclassname = "DowngradeSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "DowngradeSound"];

    function initFields_DowngradeSound() {
    }
    function staticGet_soundInterface() {
        if (::DowngradeSound.jclinitstate[0] != 3) {
            ::jclinit(::DowngradeSound);
            if (!("DowngradeSound.soundInterface" in ::jstatic)) {
                ::jstatic["DowngradeSound.soundInterface"] <- null;
                ::jstatic["DowngradeSound.soundInterface"] <- ::DowngradeSound().jinit_DowngradeSound_0();
            }
        }
        return ::jstatic["DowngradeSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::DowngradeSound.jclinitstate[0] != 3) ::jclinit(::DowngradeSound);
        ::jstatic["DowngradeSound.soundInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DowngradeSound, ["soundInterface"]);
    }
    

    function jinit_DowngradeSound_0() {
        if (::DowngradeSound.jclinitstate[0] != 3) ::jclinit(::DowngradeSound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/downgrade.wav");
        this.initFields_DowngradeSound();
        return this;
    }
    

    function getInstance_0() {
        return ::DowngradeSound.staticGet_soundInterface();
    }
}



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

::UpgradeSound <- class(::CompositeSound) {
    static jclassname = "UpgradeSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "UpgradeSound"];

    function initFields_UpgradeSound() {
    }
    function staticGet_soundInterface() {
        if (::UpgradeSound.jclinitstate[0] != 3) {
            ::jclinit(::UpgradeSound);
            if (!("UpgradeSound.soundInterface" in ::jstatic)) {
                ::jstatic["UpgradeSound.soundInterface"] <- null;
                ::jstatic["UpgradeSound.soundInterface"] <- ::UpgradeSound().jinit_UpgradeSound_0();
            }
        }
        return ::jstatic["UpgradeSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::UpgradeSound.jclinitstate[0] != 3) ::jclinit(::UpgradeSound);
        ::jstatic["UpgradeSound.soundInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UpgradeSound, ["soundInterface"]);
    }
    

    function jinit_UpgradeSound_0() {
        if (::UpgradeSound.jclinitstate[0] != 3) ::jclinit(::UpgradeSound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/upgrade.wav");
        this.initFields_UpgradeSound();
        return this;
    }
    

    function getInstance_0() {
        return ::UpgradeSound.staticGet_soundInterface();
    }
}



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
// package org.allbinary.ag.weapon.media.audio

::DropWeaponSound <- class(::CompositeSound) {
    static jclassname = "DropWeaponSound";
    static jpackage = "org.allbinary.ag.weapon.media.audio";
    static jinterfaces = " ";

    function initFields_DropWeaponSound() {
    }
    function staticGet_soundInterface() {
        if (!("DropWeaponSound.soundInterface" in ::jstatic)) {
            ::jstatic["DropWeaponSound.soundInterface"] <- null;
            ::jstatic["DropWeaponSound.soundInterface"] <- ::DropWeaponSound().jinit_DropWeaponSound_0();
        }
        return ::jstatic["DropWeaponSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        ::jstatic["DropWeaponSound.soundInterface"] <- value;
        return value;
    };
    

    function jinit_DropWeaponSound_0() {
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/mine.wav");
        this.initFields_DropWeaponSound();
        return this;
    }
    

    function getInstance_0() {
        return ::DropWeaponSound.staticGet_soundInterface();
    }
}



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

::ExplosionBasicSound <- class(::CompositeSound) {
    static jclassname = "ExplosionBasicSound";
    static jpackage = "org.allbinary.ag.weapon.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "ExplosionBasicSound"];

    function initFields_ExplosionBasicSound() {
    }
    function staticGet_soundInterface() {
        if (::ExplosionBasicSound.jclinitstate[0] != 3) {
            ::jclinit(::ExplosionBasicSound);
            if (!("ExplosionBasicSound.soundInterface" in ::jstatic)) {
                ::jstatic["ExplosionBasicSound.soundInterface"] <- null;
                ::jstatic["ExplosionBasicSound.soundInterface"] <- ::ExplosionBasicSound().jinit_ExplosionBasicSound_0();
            }
        }
        return ::jstatic["ExplosionBasicSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::ExplosionBasicSound.jclinitstate[0] != 3) ::jclinit(::ExplosionBasicSound);
        ::jstatic["ExplosionBasicSound.soundInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ExplosionBasicSound, ["soundInterface"]);
    }
    

    function jinit_ExplosionBasicSound_0() {
        if (::ExplosionBasicSound.jclinitstate[0] != 3) ::jclinit(::ExplosionBasicSound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/explosion.wav");
        this.initFields_ExplosionBasicSound();
        return this;
    }
    

    function getInstance_0() {
        return ::ExplosionBasicSound.staticGet_soundInterface();
    }
}



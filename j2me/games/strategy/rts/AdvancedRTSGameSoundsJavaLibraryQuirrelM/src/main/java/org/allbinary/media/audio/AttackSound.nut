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

::AttackSound <- class(::CompositeSound) {
    static jclassname = "AttackSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "AttackSound"];

    function initFields_AttackSound() {
    }
    function staticGet_soundInterface() {
        if (::AttackSound.jclinitstate[0] != 3) {
            ::jclinit(::AttackSound);
            if (!("AttackSound.soundInterface" in ::jstatic)) {
                ::jstatic["AttackSound.soundInterface"] <- null;
                ::jstatic["AttackSound.soundInterface"] <- ::AttackSound().jinit_AttackSound_0();
            }
        }
        return ::jstatic["AttackSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::AttackSound.jclinitstate[0] != 3) ::jclinit(::AttackSound);
        ::jstatic["AttackSound.soundInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AttackSound, ["soundInterface"]);
    }
    

    function jinit_AttackSound_0() {
        if (::AttackSound.jclinitstate[0] != 3) ::jclinit(::AttackSound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/attack.wav");
        this.initFields_AttackSound();
        return this;
    }
    

    function getInstance_0() {
        return ::AttackSound.staticGet_soundInterface();
    }
}



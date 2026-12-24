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

::BuildingSound <- class(::CompositeSound) {
    static jclassname = "BuildingSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "BuildingSound"];

    function initFields_BuildingSound() {
    }
    function staticGet_soundInterface() {
        if (::BuildingSound.jclinitstate[0] != 3) {
            ::jclinit(::BuildingSound);
            if (!("BuildingSound.soundInterface" in ::jstatic)) {
                ::jstatic["BuildingSound.soundInterface"] <- null;
                ::jstatic["BuildingSound.soundInterface"] <- ::BuildingSound().jinit_BuildingSound_0();
            }
        }
        return ::jstatic["BuildingSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        if (::BuildingSound.jclinitstate[0] != 3) ::jclinit(::BuildingSound);
        ::jstatic["BuildingSound.soundInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BuildingSound, ["soundInterface"]);
    }
    

    function jinit_BuildingSound_0() {
        if (::BuildingSound.jclinitstate[0] != 3) ::jclinit(::BuildingSound);
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/building.wav");
        this.initFields_BuildingSound();
        return this;
    }
    

    function getInstance_0() {
        return ::BuildingSound.staticGet_soundInterface();
    }
}



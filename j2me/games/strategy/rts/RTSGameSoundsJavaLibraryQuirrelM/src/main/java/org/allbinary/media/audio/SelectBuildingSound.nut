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

::SelectBuildingSound <- class(::CompositeSound) {
    static jclassname = "SelectBuildingSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_SelectBuildingSound() {
    }
    function staticGet_soundInterface() {
        if (!("SelectBuildingSound.soundInterface" in ::jstatic)) {
            ::jstatic["SelectBuildingSound.soundInterface"] <- null;
            ::jstatic["SelectBuildingSound.soundInterface"] <- ::SelectBuildingSound().jinit_SelectBuildingSound_0();
        }
        return ::jstatic["SelectBuildingSound.soundInterface"];
    }
    function staticSet_soundInterface(value) {
        ::jstatic["SelectBuildingSound.soundInterface"] <- value;
        return value;
    };
    

    function jinit_SelectBuildingSound_0() {
        ::CompositeSound.jinit_CompositeSound_1.call(this, "resource:/wav/select_building.wav");
        this.initFields_SelectBuildingSound();
        return this;
    }
    

    function getInstance_0() {
        return ::SelectBuildingSound.staticGet_soundInterface();
    }
}



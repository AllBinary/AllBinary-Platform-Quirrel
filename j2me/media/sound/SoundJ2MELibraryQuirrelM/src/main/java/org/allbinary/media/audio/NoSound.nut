/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::NoSound <- class(::Sound) {
    static jclassname = "NoSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_NoSound() {
    }
    function staticGet_instance() {
        if (!("NoSound.instance" in ::jstatic)) {
            ::jstatic["NoSound.instance"] <- null;
            ::jstatic["NoSound.instance"] <- ::NoSound().jinit_NoSound_0();
        }
        return ::jstatic["NoSound.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["NoSound.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::NoSound.staticGet_instance();
    }
    

    function jinit_NoSound_0() {
        ::Sound.jinit_Sound_1.call(this, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.initFields_NoSound();
        this.setPlayerP_1(::NoPlayer.staticGet_NO_PLAYER());
        return this;
    }
}



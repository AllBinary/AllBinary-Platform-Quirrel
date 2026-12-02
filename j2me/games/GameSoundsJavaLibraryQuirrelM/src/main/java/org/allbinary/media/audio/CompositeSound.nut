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

::CompositeSound <- class(::Sound) {
    static jclassname = "CompositeSound";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";

    function initFields_CompositeSound() {
    }
    

    function jinit_CompositeSound_1(resource) {
        ::Sound.jinit_Sound_1.call(this, resource);
        this.initFields_CompositeSound();
        return this;
    }
    

    function init_0() {
        this.setPlayerP_1(::PlayerComposite().jinit_PlayerComposite_2(::AllBinaryMediaManager.createPlayer_1(this.getResource_0()), 570));
    }
}



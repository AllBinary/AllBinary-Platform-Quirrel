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

::NoPlayer <- class(::BasicPlayer) {
    static jclassname = "NoPlayer";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "NoPlayer"];

    function initFields_NoPlayer() {
    }
    function staticGet_NO_PLAYER() {
        if (::NoPlayer.jclinitstate[0] != 3) {
            ::jclinit(::NoPlayer);
            if (!("NoPlayer.NO_PLAYER" in ::jstatic)) {
                ::jstatic["NoPlayer.NO_PLAYER"] <- null;
                ::jstatic["NoPlayer.NO_PLAYER"] <- ::NoPlayer().jinit_NoPlayer_0();
            }
        }
        return ::jstatic["NoPlayer.NO_PLAYER"];
    }
    function staticSet_NO_PLAYER(value) {
        if (::NoPlayer.jclinitstate[0] != 3) ::jclinit(::NoPlayer);
        ::jstatic["NoPlayer.NO_PLAYER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoPlayer, ["NO_PLAYER"]);
    }
    

    function jinit_NoPlayer_0() {
        if (::NoPlayer.jclinitstate[0] != 3) ::jclinit(::NoPlayer);
        ::BasicPlayer.jinit_BasicPlayer_0.call(this);
        this.initFields_NoPlayer();
        return this;
    }
    

    function close_0() {
    }
    

    function getContentType_0() {
        return ::StringUtil.getInstance_0().NULL_STRING;
    }
    

    function getControl_1(controlType) {
        return ::NullControl().jinit_NullControl_0();
    }
    

    function getControls_0() {
        return ::jnewarray(0, null);
    }
}



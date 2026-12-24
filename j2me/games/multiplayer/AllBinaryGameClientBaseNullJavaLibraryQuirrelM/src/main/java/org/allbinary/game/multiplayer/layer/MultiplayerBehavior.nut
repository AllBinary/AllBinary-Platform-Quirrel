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
// package org.allbinary.game.multiplayer.layer

::MultiplayerBehavior <- class(::JObject) {
    static jclassname = "MultiplayerBehavior";
    static jpackage = "org.allbinary.game.multiplayer.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "MultiplayerBehavior"];

    function initFields_MultiplayerBehavior() {
    }
    function staticGet_NULL_MULTIPLAYER_BEHAVIOR() {
        if (::MultiplayerBehavior.jclinitstate[0] != 3) {
            ::jclinit(::MultiplayerBehavior);
            if (!("MultiplayerBehavior.NULL_MULTIPLAYER_BEHAVIOR" in ::jstatic)) {
                ::jstatic["MultiplayerBehavior.NULL_MULTIPLAYER_BEHAVIOR"] <- null;
                ::jstatic["MultiplayerBehavior.NULL_MULTIPLAYER_BEHAVIOR"] <- ::MultiplayerBehavior().jinit_MultiplayerBehavior_1(::StringUtil.getInstance_0().EMPTY_STRING);
            }
        }
        return ::jstatic["MultiplayerBehavior.NULL_MULTIPLAYER_BEHAVIOR"];
    }
    function staticSet_NULL_MULTIPLAYER_BEHAVIOR(value) {
        if (::MultiplayerBehavior.jclinitstate[0] != 3) ::jclinit(::MultiplayerBehavior);
        ::jstatic["MultiplayerBehavior.NULL_MULTIPLAYER_BEHAVIOR"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MultiplayerBehavior, ["NULL_MULTIPLAYER_BEHAVIOR"]);
    }
    

    function jinit_MultiplayerBehavior_1(username) {
        if (::MultiplayerBehavior.jclinitstate[0] != 3) ::jclinit(::MultiplayerBehavior);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MultiplayerBehavior();
        return this;
    }
    

    function startTick_0() {
    }
    

    function endTick_0() {
    }
    

    function getApproximateElapsed_0() {
        return 0;
    }
}



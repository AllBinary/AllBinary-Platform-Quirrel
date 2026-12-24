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
// package org.allbinary.animation

::AnimationEventHandler <- class(::BasicEventHandler) {
    static jclassname = "AnimationEventHandler";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    static jclinitstate = [0, "AnimationEventHandler"];

    function initFields_AnimationEventHandler() {
    }
    function staticGet_eventHandler() {
        if (::AnimationEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::AnimationEventHandler);
            if (!("AnimationEventHandler.eventHandler" in ::jstatic)) {
                ::jstatic["AnimationEventHandler.eventHandler"] <- null;
                ::jstatic["AnimationEventHandler.eventHandler"] <- ::AnimationEventHandler().jinit_AnimationEventHandler_0();
            }
        }
        return ::jstatic["AnimationEventHandler.eventHandler"];
    }
    function staticSet_eventHandler(value) {
        if (::AnimationEventHandler.jclinitstate[0] != 3) ::jclinit(::AnimationEventHandler);
        ::jstatic["AnimationEventHandler.eventHandler"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AnimationEventHandler, ["eventHandler"]);
    }
    

    function jinit_AnimationEventHandler_0() {
        if (::AnimationEventHandler.jclinitstate[0] != 3) ::jclinit(::AnimationEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_AnimationEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::AnimationEventHandler.staticGet_eventHandler();
    }
}



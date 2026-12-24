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
// package org.allbinary.game.displayable.canvas

::NoMenuInputProcessor <- class(::BasicMenuInputProcessor) {
    static jclassname = "NoMenuInputProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "NoMenuInputProcessor"];

    function initFields_NoMenuInputProcessor() {
    }
    function staticGet_SINGLETON() {
        if (::NoMenuInputProcessor.jclinitstate[0] != 3) {
            ::jclinit(::NoMenuInputProcessor);
            if (!("NoMenuInputProcessor.SINGLETON" in ::jstatic)) {
                ::jstatic["NoMenuInputProcessor.SINGLETON"] <- null;
                ::jstatic["NoMenuInputProcessor.SINGLETON"] <- ::NoMenuInputProcessor().jinit_NoMenuInputProcessor_0();
            }
        }
        return ::jstatic["NoMenuInputProcessor.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::NoMenuInputProcessor.jclinitstate[0] != 3) ::jclinit(::NoMenuInputProcessor);
        ::jstatic["NoMenuInputProcessor.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoMenuInputProcessor, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::NoMenuInputProcessor.staticGet_SINGLETON();
    }
    

    function jinit_NoMenuInputProcessor_0() {
        if (::NoMenuInputProcessor.jclinitstate[0] != 3) ::jclinit(::NoMenuInputProcessor);
        ::BasicMenuInputProcessor.jinit_BasicMenuInputProcessor_3.call(this, ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0(), ::jint(-1), ::NullCanvas.staticGet_NULL_CANVAS());
        this.initFields_NoMenuInputProcessor();
        return this;
    }
    

    function onDownGameKeyEvent_1(gameKeyEvent) {
    }
    

    function onUpGameKeyEvent_1(gameKeyEvent) {
    }
    

    function onMotionGestureEvent_1(motionGestureEvent) {
    }
}



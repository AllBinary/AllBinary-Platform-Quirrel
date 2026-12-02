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
// package org.allbinary.animation.transition

::RunAtEndAnimationListener <- class(::JObject) {
    static jclassname = "RunAtEndAnimationListener";
    static jpackage = "org.allbinary.animation.transition";
    static jinterfaces = " AnimationListenerInterface ";
    runnable = null;

    function initFields_RunAtEndAnimationListener() {
        ;
    }
    

    function jinit_RunAtEndAnimationListener_1(runnable) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RunAtEndAnimationListener();
        this.runnable = runnable;
        return this;
    }
    

    function onPlatformAnimationStart_0() {
    }
    

    function onPlatformAnimationEnd_0() {
    }
    

    function onPlatformAnimationRepeat_0() {
    }
}



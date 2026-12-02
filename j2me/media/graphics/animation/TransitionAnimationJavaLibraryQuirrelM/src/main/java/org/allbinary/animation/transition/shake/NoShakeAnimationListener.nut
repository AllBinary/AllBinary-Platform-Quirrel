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
// package org.allbinary.animation.transition.shake

::NoShakeAnimationListener <- class(::ShakeAnimationListener) {
    static jclassname = "NoShakeAnimationListener";
    static jpackage = "org.allbinary.animation.transition.shake";
    static jinterfaces = " ";

    function initFields_NoShakeAnimationListener() {
    }

    function jinit_NoShakeAnimationListener_0() {
        ::ShakeAnimationListener.jinit_ShakeAnimationListener_0.call(this);
        this.initFields_NoShakeAnimationListener();
        return this;
    }
    function staticGet_NO_SHAKE_ANIMATION_LISTENER() {
        if (!("NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENER" in ::jstatic)) {
            ::jstatic["NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENER"] <- null;
            ::jstatic["NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENER"] <- ::NoShakeAnimationListener().jinit_NoShakeAnimationListener_0();
        }
        return ::jstatic["NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENER"];
    }
    function staticSet_NO_SHAKE_ANIMATION_LISTENER(value) {
        ::jstatic["NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENER"] <- value;
        return value;
    };
}



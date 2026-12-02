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

::ShakeAnimationListenerFactory <- class(::JObject) {
    static jclassname = "ShakeAnimationListenerFactory";
    static jpackage = "org.allbinary.animation.transition.shake";
    static jinterfaces = " ";

    function initFields_ShakeAnimationListenerFactory() {
    }

    function jinit_ShakeAnimationListenerFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShakeAnimationListenerFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::NoShakeAnimationListener().jinit_NoShakeAnimationListener_0();
    }
}



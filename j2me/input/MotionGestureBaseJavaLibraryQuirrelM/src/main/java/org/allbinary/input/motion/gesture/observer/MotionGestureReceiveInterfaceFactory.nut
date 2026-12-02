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
// package org.allbinary.input.motion.gesture.observer

::MotionGestureReceiveInterfaceFactory <- class(::JObject) {
    static jclassname = "MotionGestureReceiveInterfaceFactory";
    static jpackage = "org.allbinary.input.motion.gesture.observer";
    static jinterfaces = " ";

    function initFields_MotionGestureReceiveInterfaceFactory() {
    }

    function jinit_MotionGestureReceiveInterfaceFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionGestureReceiveInterfaceFactory();
        return this;
    }
    

    function getInstance_0() {
        local configuration = ::MotionGestureConfigurationFactory.getInstance_0();
        if (!configuration.isExecutingActionsAllowed_0()) {
            return ::NullCompleteMotionGestureReceiver().jinit_NullCompleteMotionGestureReceiver_0();
        } else {
            return ::ResolveCompleteMotionGestureListener().jinit_ResolveCompleteMotionGestureListener_0();
        }
    }
}



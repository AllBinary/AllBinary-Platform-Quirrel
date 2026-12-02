/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion

::GameInputMotionEventProcessorFactory <- class(::JObject) {
    static jclassname = "GameInputMotionEventProcessorFactory";
    static jpackage = "org.allbinary.android.input.motion";
    static jinterfaces = " ";

    function initFields_GameInputMotionEventProcessorFactory() {
    }

    function jinit_GameInputMotionEventProcessorFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameInputMotionEventProcessorFactory();
        return this;
    }
    

    function getInstance_0() {
        local SDK_VERSION = ::AndroidInfoFactory.getInstance_0().getVersion_0();
        if ((SDK_VERSION <= 4)) {
            return ::GameInputMotionEventProcessorAPI1.getInstance_0();
        } else {
            return ::GameInputMotionEventProcessorAPI5.getInstance_0();
        }
    }
}



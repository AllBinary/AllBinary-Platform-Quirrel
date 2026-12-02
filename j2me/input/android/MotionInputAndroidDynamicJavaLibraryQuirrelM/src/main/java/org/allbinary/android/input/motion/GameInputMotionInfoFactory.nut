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

::GameInputMotionInfoFactory <- class(::JObject) {
    static jclassname = "GameInputMotionInfoFactory";
    static jpackage = "org.allbinary.android.input.motion";
    static jinterfaces = " ";

    function initFields_GameInputMotionInfoFactory() {
    }

    function jinit_GameInputMotionInfoFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameInputMotionInfoFactory();
        return this;
    }
    

    function getInstance_0() {
        local SDK_VERSION = ::AndroidInfoFactory.getInstance_0().getVersion_0();
        if ((SDK_VERSION <= 4)) {
            return ::GameInputMotionInfoAPI1.getInstance_0();
        } else {
            return ::GameInputMotionInfoAPI5.getInstance_0();
        }
    }
}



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

::GameInputMotionInfo <- class(::JObject) {
    static jclassname = "GameInputMotionInfo";
    static jpackage = "org.allbinary.android.input.motion";
    static jinterfaces = " ";
    MAX_API = 0;
    MAX_POINTERS = 0;

    function initFields_GameInputMotionInfo() {
        ;
        ;
    }
    

    function jinit_GameInputMotionInfo_2(maxApi, maxPointers) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameInputMotionInfo();
        this.MAX_API = maxApi;
        this.MAX_POINTERS = maxPointers;
        return this;
    }
}



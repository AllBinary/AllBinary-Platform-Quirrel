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
// package org.allbinary.system

//ActualPlatform
::Memory <- class(::JObject) {
    static jclassname = "Memory";
    static jpackage = "org.allbinary.system";
    static jinterfaces = " ";

    function initFields_Memory() {
    }

    function jinit_Memory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Memory();
        return this;
    }
    

    function getInfo_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local maxUtilizedMemoryAvailable = ::Runtime.getRuntime_0().maxMemory_0();
        local memoryUsed = ::Runtime.getRuntime_0().totalMemory_0();
        stringBuffer.append_1("APK Memory: Available: ");
        stringBuffer.appendlong_1(maxUtilizedMemoryAvailable);
        stringBuffer.append_1("/");
        stringBuffer.appendlong_1(::Runtime.getRuntime_0().maxMemory_0());
        stringBuffer.append_1(" Used: ");
        stringBuffer.appendlong_1(memoryUsed);
        stringBuffer.append_1(" Free: ");
        stringBuffer.appendlong_1((maxUtilizedMemoryAvailable - memoryUsed));
        stringBuffer.append_1("/");
        stringBuffer.appendlong_1((::Runtime.getRuntime_0().maxMemory_0() - memoryUsed));
        return ::jcall(stringBuffer, "toString_0");
    }
}



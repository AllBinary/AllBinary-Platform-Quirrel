/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.logic.communication.log

::ExceptionFactory <- class(::JObject) {
    static jclassname = "ExceptionFactory";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";

    function initFields_ExceptionFactory() {
    }

    function jinit_ExceptionFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ExceptionFactory();
        return this;
    }
    

    function createThrowable_1(message) {
        return ::Throwable().jinit_Throwable_1(message);
    }
}



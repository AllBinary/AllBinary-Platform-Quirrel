/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.device

::OpenGLESGraphicsFactory <- class(::JObject) {
    static jclassname = "OpenGLESGraphicsFactory";
    static jpackage = "org.allbinary.device";
    static jinterfaces = " ";

    function initFields_OpenGLESGraphicsFactory() {
    }

    function jinit_OpenGLESGraphicsFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLESGraphicsFactory();
        return this;
    }
    

    function getOpenGLESGraphicsInstance_0() {
        return ::OpenGLESNullGraphicsFactory.getInstance_0();
    }
}



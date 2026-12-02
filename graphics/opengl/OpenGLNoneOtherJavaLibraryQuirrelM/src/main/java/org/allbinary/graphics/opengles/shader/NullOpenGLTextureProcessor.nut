/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.opengles.shader

::NullOpenGLTextureProcessor <- class(::JObject) {
    static jclassname = "NullOpenGLTextureProcessor";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";

    function initFields_NullOpenGLTextureProcessor() {
    }

    function jinit_NullOpenGLTextureProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullOpenGLTextureProcessor();
        return this;
    }
    function staticGet_instance() {
        if (!("NullOpenGLTextureProcessor.instance" in ::jstatic)) {
            ::jstatic["NullOpenGLTextureProcessor.instance"] <- null;
            ::jstatic["NullOpenGLTextureProcessor.instance"] <- ::OpenGLObject3dProcessor().jinit_OpenGLObject3dProcessor_0();
        }
        return ::jstatic["NullOpenGLTextureProcessor.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["NullOpenGLTextureProcessor.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::NullOpenGLTextureProcessor.staticGet_instance();
    }
}



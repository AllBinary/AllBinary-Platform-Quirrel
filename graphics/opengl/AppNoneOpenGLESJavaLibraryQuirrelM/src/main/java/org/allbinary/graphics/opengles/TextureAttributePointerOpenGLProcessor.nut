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
// package org.allbinary.graphics.opengles

::TextureAttributePointerOpenGLProcessor <- class(::ObjectThreedOpenGLProcessor) {
    static jclassname = "TextureAttributePointerOpenGLProcessor";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "TextureAttributePointerOpenGLProcessor"];

    function initFields_TextureAttributePointerOpenGLProcessor() {
    }
    function staticGet_instance() {
        if (::TextureAttributePointerOpenGLProcessor.jclinitstate[0] != 3) {
            ::jclinit(::TextureAttributePointerOpenGLProcessor);
            if (!("TextureAttributePointerOpenGLProcessor.instance" in ::jstatic)) {
                ::jstatic["TextureAttributePointerOpenGLProcessor.instance"] <- null;
                ::jstatic["TextureAttributePointerOpenGLProcessor.instance"] <- ::TextureAttributePointerOpenGLProcessor().jinit_TextureAttributePointerOpenGLProcessor_0();
            }
        }
        return ::jstatic["TextureAttributePointerOpenGLProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::TextureAttributePointerOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::TextureAttributePointerOpenGLProcessor);
        ::jstatic["TextureAttributePointerOpenGLProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TextureAttributePointerOpenGLProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TextureAttributePointerOpenGLProcessor.staticGet_instance();
    }
    

    function jinit_TextureAttributePointerOpenGLProcessor_0() {
        if (::TextureAttributePointerOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::TextureAttributePointerOpenGLProcessor);
        ::ObjectThreedOpenGLProcessor.jinit_ObjectThreedOpenGLProcessor_0.call(this);
        this.initFields_TextureAttributePointerOpenGLProcessor();
        return this;
    }
    

    function process_2(gl, anyType) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



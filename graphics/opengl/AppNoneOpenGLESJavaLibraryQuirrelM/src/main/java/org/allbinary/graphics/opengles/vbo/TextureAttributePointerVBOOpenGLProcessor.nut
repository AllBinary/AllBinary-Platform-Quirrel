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
// package org.allbinary.graphics.opengles.vbo

::TextureAttributePointerVBOOpenGLProcessor <- class(::ObjectThreedOpenGLProcessor) {
    static jclassname = "TextureAttributePointerVBOOpenGLProcessor";
    static jpackage = "org.allbinary.graphics.opengles.vbo";
    static jinterfaces = " ";
    static jclinitstate = [0, "TextureAttributePointerVBOOpenGLProcessor"];

    function initFields_TextureAttributePointerVBOOpenGLProcessor() {
    }
    function staticGet_instance() {
        if (::TextureAttributePointerVBOOpenGLProcessor.jclinitstate[0] != 3) {
            ::jclinit(::TextureAttributePointerVBOOpenGLProcessor);
            if (!("TextureAttributePointerVBOOpenGLProcessor.instance" in ::jstatic)) {
                ::jstatic["TextureAttributePointerVBOOpenGLProcessor.instance"] <- null;
                ::jstatic["TextureAttributePointerVBOOpenGLProcessor.instance"] <- ::TextureAttributePointerVBOOpenGLProcessor().jinit_TextureAttributePointerVBOOpenGLProcessor_0();
            }
        }
        return ::jstatic["TextureAttributePointerVBOOpenGLProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::TextureAttributePointerVBOOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::TextureAttributePointerVBOOpenGLProcessor);
        ::jstatic["TextureAttributePointerVBOOpenGLProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TextureAttributePointerVBOOpenGLProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TextureAttributePointerVBOOpenGLProcessor.staticGet_instance();
    }
    

    function jinit_TextureAttributePointerVBOOpenGLProcessor_0() {
        if (::TextureAttributePointerVBOOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::TextureAttributePointerVBOOpenGLProcessor);
        ::ObjectThreedOpenGLProcessor.jinit_ObjectThreedOpenGLProcessor_0.call(this);
        this.initFields_TextureAttributePointerVBOOpenGLProcessor();
        return this;
    }
    

    function process_2(gl, anyType) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



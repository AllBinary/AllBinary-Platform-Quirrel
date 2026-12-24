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

::VertexAttributePointerVBOOpenGLProcessor <- class(::ObjectThreedOpenGLProcessor) {
    static jclassname = "VertexAttributePointerVBOOpenGLProcessor";
    static jpackage = "org.allbinary.graphics.opengles.vbo";
    static jinterfaces = " ";
    static jclinitstate = [0, "VertexAttributePointerVBOOpenGLProcessor"];

    function initFields_VertexAttributePointerVBOOpenGLProcessor() {
    }
    function staticGet_instance() {
        if (::VertexAttributePointerVBOOpenGLProcessor.jclinitstate[0] != 3) {
            ::jclinit(::VertexAttributePointerVBOOpenGLProcessor);
            if (!("VertexAttributePointerVBOOpenGLProcessor.instance" in ::jstatic)) {
                ::jstatic["VertexAttributePointerVBOOpenGLProcessor.instance"] <- null;
                ::jstatic["VertexAttributePointerVBOOpenGLProcessor.instance"] <- ::VertexAttributePointerVBOOpenGLProcessor().jinit_VertexAttributePointerVBOOpenGLProcessor_0();
            }
        }
        return ::jstatic["VertexAttributePointerVBOOpenGLProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::VertexAttributePointerVBOOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::VertexAttributePointerVBOOpenGLProcessor);
        ::jstatic["VertexAttributePointerVBOOpenGLProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::VertexAttributePointerVBOOpenGLProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::VertexAttributePointerVBOOpenGLProcessor.staticGet_instance();
    }
    

    function jinit_VertexAttributePointerVBOOpenGLProcessor_0() {
        if (::VertexAttributePointerVBOOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::VertexAttributePointerVBOOpenGLProcessor);
        ::ObjectThreedOpenGLProcessor.jinit_ObjectThreedOpenGLProcessor_0.call(this);
        this.initFields_VertexAttributePointerVBOOpenGLProcessor();
        return this;
    }
    

    function process_2(gl, anyType) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



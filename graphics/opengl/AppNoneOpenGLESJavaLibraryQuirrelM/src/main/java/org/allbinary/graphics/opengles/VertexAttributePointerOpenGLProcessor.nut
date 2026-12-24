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

::VertexAttributePointerOpenGLProcessor <- class(::ObjectThreedOpenGLProcessor) {
    static jclassname = "VertexAttributePointerOpenGLProcessor";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "VertexAttributePointerOpenGLProcessor"];

    function initFields_VertexAttributePointerOpenGLProcessor() {
    }
    function staticGet_instance() {
        if (::VertexAttributePointerOpenGLProcessor.jclinitstate[0] != 3) {
            ::jclinit(::VertexAttributePointerOpenGLProcessor);
            if (!("VertexAttributePointerOpenGLProcessor.instance" in ::jstatic)) {
                ::jstatic["VertexAttributePointerOpenGLProcessor.instance"] <- null;
                ::jstatic["VertexAttributePointerOpenGLProcessor.instance"] <- ::VertexAttributePointerOpenGLProcessor().jinit_VertexAttributePointerOpenGLProcessor_0();
            }
        }
        return ::jstatic["VertexAttributePointerOpenGLProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::VertexAttributePointerOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::VertexAttributePointerOpenGLProcessor);
        ::jstatic["VertexAttributePointerOpenGLProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::VertexAttributePointerOpenGLProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::VertexAttributePointerOpenGLProcessor.staticGet_instance();
    }
    

    function jinit_VertexAttributePointerOpenGLProcessor_0() {
        if (::VertexAttributePointerOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::VertexAttributePointerOpenGLProcessor);
        ::ObjectThreedOpenGLProcessor.jinit_ObjectThreedOpenGLProcessor_0.call(this);
        this.initFields_VertexAttributePointerOpenGLProcessor();
        return this;
    }
    

    function process_2(gl, anyType) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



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

::WithNormalAttributePointerOpenGLProcessor <- class(::ObjectThreedOpenGLProcessor) {
    static jclassname = "WithNormalAttributePointerOpenGLProcessor";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "WithNormalAttributePointerOpenGLProcessor"];

    function initFields_WithNormalAttributePointerOpenGLProcessor() {
    }
    function staticGet_instance() {
        if (::WithNormalAttributePointerOpenGLProcessor.jclinitstate[0] != 3) {
            ::jclinit(::WithNormalAttributePointerOpenGLProcessor);
            if (!("WithNormalAttributePointerOpenGLProcessor.instance" in ::jstatic)) {
                ::jstatic["WithNormalAttributePointerOpenGLProcessor.instance"] <- null;
                ::jstatic["WithNormalAttributePointerOpenGLProcessor.instance"] <- ::WithNormalAttributePointerOpenGLProcessor().jinit_WithNormalAttributePointerOpenGLProcessor_0();
            }
        }
        return ::jstatic["WithNormalAttributePointerOpenGLProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::WithNormalAttributePointerOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::WithNormalAttributePointerOpenGLProcessor);
        ::jstatic["WithNormalAttributePointerOpenGLProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WithNormalAttributePointerOpenGLProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::WithNormalAttributePointerOpenGLProcessor.staticGet_instance();
    }
    

    function jinit_WithNormalAttributePointerOpenGLProcessor_0() {
        if (::WithNormalAttributePointerOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::WithNormalAttributePointerOpenGLProcessor);
        ::ObjectThreedOpenGLProcessor.jinit_ObjectThreedOpenGLProcessor_0.call(this);
        this.initFields_WithNormalAttributePointerOpenGLProcessor();
        return this;
    }
    

    function process_2(gl, aObject3d) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



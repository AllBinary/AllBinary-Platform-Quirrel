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

::ColorAttributePointerOpenGLProcessor <- class(::ObjectThreedOpenGLProcessor) {
    static jclassname = "ColorAttributePointerOpenGLProcessor";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "ColorAttributePointerOpenGLProcessor"];

    function initFields_ColorAttributePointerOpenGLProcessor() {
    }
    function staticGet_instance() {
        if (::ColorAttributePointerOpenGLProcessor.jclinitstate[0] != 3) {
            ::jclinit(::ColorAttributePointerOpenGLProcessor);
            if (!("ColorAttributePointerOpenGLProcessor.instance" in ::jstatic)) {
                ::jstatic["ColorAttributePointerOpenGLProcessor.instance"] <- null;
                ::jstatic["ColorAttributePointerOpenGLProcessor.instance"] <- ::ColorAttributePointerOpenGLProcessor().jinit_ColorAttributePointerOpenGLProcessor_0();
            }
        }
        return ::jstatic["ColorAttributePointerOpenGLProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::ColorAttributePointerOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::ColorAttributePointerOpenGLProcessor);
        ::jstatic["ColorAttributePointerOpenGLProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ColorAttributePointerOpenGLProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ColorAttributePointerOpenGLProcessor.staticGet_instance();
    }
    

    function jinit_ColorAttributePointerOpenGLProcessor_0() {
        if (::ColorAttributePointerOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::ColorAttributePointerOpenGLProcessor);
        ::ObjectThreedOpenGLProcessor.jinit_ObjectThreedOpenGLProcessor_0.call(this);
        this.initFields_ColorAttributePointerOpenGLProcessor();
        return this;
    }
    

    function process_2(gl, anyType) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



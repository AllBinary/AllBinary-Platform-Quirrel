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

::ColorAttributePointerVBOOpenGLProcessor <- class(::ObjectThreedOpenGLProcessor) {
    static jclassname = "ColorAttributePointerVBOOpenGLProcessor";
    static jpackage = "org.allbinary.graphics.opengles.vbo";
    static jinterfaces = " ";

    function initFields_ColorAttributePointerVBOOpenGLProcessor() {
    }
    function staticGet_instance() {
        if (!("ColorAttributePointerVBOOpenGLProcessor.instance" in ::jstatic)) {
            ::jstatic["ColorAttributePointerVBOOpenGLProcessor.instance"] <- null;
            ::jstatic["ColorAttributePointerVBOOpenGLProcessor.instance"] <- ::ColorAttributePointerVBOOpenGLProcessor().jinit_ColorAttributePointerVBOOpenGLProcessor_0();
        }
        return ::jstatic["ColorAttributePointerVBOOpenGLProcessor.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ColorAttributePointerVBOOpenGLProcessor.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ColorAttributePointerVBOOpenGLProcessor.staticGet_instance();
    }
    

    function jinit_ColorAttributePointerVBOOpenGLProcessor_0() {
        ::ObjectThreedOpenGLProcessor.jinit_ObjectThreedOpenGLProcessor_0.call(this);
        this.initFields_ColorAttributePointerVBOOpenGLProcessor();
        return this;
    }
    

    function process_2(gl, anyType) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



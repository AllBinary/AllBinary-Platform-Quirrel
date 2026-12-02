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
// package org.allbinary.image.opengles

::OpenGLESImageProcessor <- class(::JObject) {
    static jclassname = "OpenGLESImageProcessor";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";

    function initFields_OpenGLESImageProcessor() {
    }

    function jinit_OpenGLESImageProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLESImageProcessor();
        return this;
    }
    function staticGet_instance() {
        if (!("OpenGLESImageProcessor.instance" in ::jstatic)) {
            ::jstatic["OpenGLESImageProcessor.instance"] <- null;
            ::jstatic["OpenGLESImageProcessor.instance"] <- ::OpenGLESImageProcessor().jinit_OpenGLESImageProcessor_0();
        }
        return ::jstatic["OpenGLESImageProcessor.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["OpenGLESImageProcessor.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::OpenGLESImageProcessor.staticGet_instance();
    }
    

    function translate_3(gl, translateX, translateY) {
        gl.glTranslatef_3(translateX, translateY, 0);
    }
    

    function rotate_2(gl, angle) {
        gl.glRotatef_4(-angle, 0, 0, 1);
    }
    

    function scale_3(gl, scaleX, scaleY) {
        gl.glScalef_3(scaleX, scaleY, 1);
    }
    

    function colorMask_5(gl, red, green, blue, alpha) {
    }
}



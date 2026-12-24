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

::ModifierOpenGLESImageProcessor <- class(::OpenGLESImageProcessor) {
    static jclassname = "ModifierOpenGLESImageProcessor";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "ModifierOpenGLESImageProcessor"];

    function initFields_ModifierOpenGLESImageProcessor() {
    }

    function jinit_ModifierOpenGLESImageProcessor_0() {
        if (::ModifierOpenGLESImageProcessor.jclinitstate[0] != 3) ::jclinit(::ModifierOpenGLESImageProcessor);
        ::OpenGLESImageProcessor.jinit_OpenGLESImageProcessor_0.call(this);
        this.initFields_ModifierOpenGLESImageProcessor();
        return this;
    }
    function staticGet_instanceC() {
        if (::ModifierOpenGLESImageProcessor.jclinitstate[0] != 3) {
            ::jclinit(::ModifierOpenGLESImageProcessor);
            if (!("ModifierOpenGLESImageProcessor.instanceC" in ::jstatic)) {
                ::jstatic["ModifierOpenGLESImageProcessor.instanceC"] <- null;
                ::jstatic["ModifierOpenGLESImageProcessor.instanceC"] <- ::ModifierOpenGLESImageProcessor().jinit_ModifierOpenGLESImageProcessor_0();
            }
        }
        return ::jstatic["ModifierOpenGLESImageProcessor.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::ModifierOpenGLESImageProcessor.jclinitstate[0] != 3) ::jclinit(::ModifierOpenGLESImageProcessor);
        ::jstatic["ModifierOpenGLESImageProcessor.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ModifierOpenGLESImageProcessor, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::ModifierOpenGLESImageProcessor.staticGet_instanceC();
    }
    

    function colorMask_5(gl, red, green, blue, alpha) {
        gl.glColor4f_4(red, green, blue, alpha);
    }
}



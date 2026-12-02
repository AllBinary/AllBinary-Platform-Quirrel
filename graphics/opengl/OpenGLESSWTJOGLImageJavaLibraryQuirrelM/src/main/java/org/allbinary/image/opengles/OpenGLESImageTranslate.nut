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
// package org.allbinary.image.opengles

::OpenGLESImageTranslate <- class(::JObject) {
    static jclassname = "OpenGLESImageTranslate";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";

    function initFields_OpenGLESImageTranslate() {
    }

    function jinit_OpenGLESImageTranslate_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLESImageTranslate();
        return this;
    }
    function staticGet_instance() {
        if (!("OpenGLESImageTranslate.instance" in ::jstatic)) {
            ::jstatic["OpenGLESImageTranslate.instance"] <- null;
            ::jstatic["OpenGLESImageTranslate.instance"] <- ::OpenGLESImageTranslate().jinit_OpenGLESImageTranslate_0();
        }
        return ::jstatic["OpenGLESImageTranslate.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["OpenGLESImageTranslate.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::OpenGLESImageTranslate.staticGet_instance();
    }
    

    function translate_4(gl, openGLESImage, x, y) {
        openGLESImage.imageProcessor.translate_3(gl, x, y);
    }
    

    function translate2_2(gl, openGLESImage) {
    }
}



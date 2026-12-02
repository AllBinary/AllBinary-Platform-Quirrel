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

::OpenGLESDeviceImageTranslate <- class(::OpenGLESImageTranslate) {
    static jclassname = "OpenGLESDeviceImageTranslate";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    translateX = 0.0;
    translateY = 0.0;
    translateX2 = 0.0;
    translateY2 = 0.0;

    function initFields_OpenGLESDeviceImageTranslate() {
        this.translateX = ::jtofloat(0.0);
        this.translateY = ::jtofloat(0.0);
        this.translateX2 = ::jtofloat(0.0);
        this.translateY2 = ::jtofloat(0.0);
    }

    function jinit_OpenGLESDeviceImageTranslate_0() {
        ::OpenGLESImageTranslate.jinit_OpenGLESImageTranslate_0.call(this);
        this.initFields_OpenGLESDeviceImageTranslate();
        return this;
    }
    

    function translate_4(gl, openGLESImage, x, y) {
        openGLESImage.imageProcessor.translate_3(gl, ::jtofloat(this.translateX + (::jtofloat(openGLESImage.openGLESImageProperties.scaleX * x))), ::jtofloat(this.translateY + (::jtofloat(openGLESImage.openGLESImageProperties.scaleY * y))));
    }
    

    function translate2_2(gl, openGLESImage) {
        openGLESImage.imageProcessor.translate_3(gl, this.translateX2, this.translateY2);
    }
}



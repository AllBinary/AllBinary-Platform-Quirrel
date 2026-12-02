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

::OpenGLESImageProperties <- class(::JObject) {
    static jclassname = "OpenGLESImageProperties";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    textureID = 0;
    scaleX = 0.0;
    scaleY = 0.0;
    scaleX2 = 0.0;
    scaleY2 = 0.0;
    angle = 0;
    redf = 0.0;
    greenf = 0.0;
    bluef = 0.0;
    alphaf = 0.0;

    function initFields_OpenGLESImageProperties() {
        this.textureID = ::jint(-1);
        this.scaleX = ::jtofloat(1.0);
        this.scaleY = ::jtofloat(1.0);
        this.scaleX2 = ::jtofloat(1.0);
        this.scaleY2 = ::jtofloat(1.0);
        this.angle = 0;
        this.redf = ::jtofloat(1.0);
        this.greenf = ::jtofloat(1.0);
        this.bluef = ::jtofloat(1.0);
        this.alphaf = ::jtofloat(1.0);
    }

    function jinit_OpenGLESImageProperties_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLESImageProperties();
        return this;
    }
}



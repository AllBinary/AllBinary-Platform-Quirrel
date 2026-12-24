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

::OpenGLESImageDraw <- class(::JObject) {
    static jclassname = "OpenGLESImageDraw";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLESImageDraw"];

    function initFields_OpenGLESImageDraw() {
    }

    function jinit_OpenGLESImageDraw_0() {
        if (::OpenGLESImageDraw.jclinitstate[0] != 3) ::jclinit(::OpenGLESImageDraw);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLESImageDraw();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLESImageDraw.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLESImageDraw);
            if (!("OpenGLESImageDraw.instance" in ::jstatic)) {
                ::jstatic["OpenGLESImageDraw.instance"] <- null;
                ::jstatic["OpenGLESImageDraw.instance"] <- ::OpenGLESImageDraw().jinit_OpenGLESImageDraw_0();
            }
        }
        return ::jstatic["OpenGLESImageDraw.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLESImageDraw.jclinitstate[0] != 3) ::jclinit(::OpenGLESImageDraw);
        ::jstatic["OpenGLESImageDraw.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLESImageDraw, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLESImageDraw.staticGet_instance();
    }
    

    function drawRegion_9(gl, viewHeight, x_src, y_src, width, height, x, y, z) {
    }
    

    function draw_4(gl, x, y, z) {
    }
}



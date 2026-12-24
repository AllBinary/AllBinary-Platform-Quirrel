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
// package org.allbinary.graphics.threed

//SWTWithoutJOGL
::SWTJOGLProcessor <- class(::JObject) {
    static jclassname = "SWTJOGLProcessor";
    static jpackage = "org.allbinary.graphics.threed";
    static jinterfaces = " Runnable ";
    static jclinitstate = [0, "SWTJOGLProcessor"];
    glHolder = null;

    function initFields_SWTJOGLProcessor() {
        this.glHolder = ::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1().jinit_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1_0();
    }

    function jinit_SWTJOGLProcessor_0() {
        if (::SWTJOGLProcessor.jclinitstate[0] != 3) ::jclinit(::SWTJOGLProcessor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SWTJOGLProcessor();
        return this;
    }
    function staticGet_instance() {
        if (::SWTJOGLProcessor.jclinitstate[0] != 3) {
            ::jclinit(::SWTJOGLProcessor);
            if (!("SWTJOGLProcessor.instance" in ::jstatic)) {
                ::jstatic["SWTJOGLProcessor.instance"] <- null;
                ::jstatic["SWTJOGLProcessor.instance"] <- ::SWTJOGLProcessor().jinit_SWTJOGLProcessor_0();
            }
        }
        return ::jstatic["SWTJOGLProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::SWTJOGLProcessor.jclinitstate[0] != 3) ::jclinit(::SWTJOGLProcessor);
        ::jstatic["SWTJOGLProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SWTJOGLProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SWTJOGLProcessor.staticGet_instance();
    }
    

    function init_2(display, comp) {
    }
    

    function isHolderCreated_0() {
        return this.glHolder.isCreated;
    }
    

    function setRenderer_1(renderer) {
    }
    

    function isJOGL_0() {
        return false;
    }
    

    function createSurface_0() {
    }
    

    function onSurfaceCreated_0() {
    }
    

    function onSurfaceChangedForEvent_1(event) {
    }
    

    function onSurfaceChanged_0() {
    }
    

    function onSurfaceChangedWH_2(width, height) {
    }
    

    function addListener_0() {
    }
    

    function addListeners_1(midlet) {
    }
    

    function run_0() {
    }
    

    function clear_0() {
    }
    

    function setCustom_3(width, height, ratio) {
    }
    

    function setRatioProcessor_1(ratioProcessor) {
    }
    

    function charWidth_2(font, ch) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function charsWidth_4(font, ch, offset, length) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function stringWidth_2(font, str) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function substringWidth_4(font, str, offset, len) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}

::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 <- class(::GLHolder) {
    static jclassname = "SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1";
    static jpackage = "org.allbinary.graphics.threed";
    static jinterfaces = " ";

    function initFields_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1() {
    }
        

        function jinit_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1_0() {
            ::GLHolder.jinit_GLHolder_0.call(this);
            this.initFields_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1();
            return this;
        }
        

        function run_1(renderer) {
        }
}



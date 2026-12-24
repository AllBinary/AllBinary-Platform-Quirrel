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

::OpenGLVersionValidator <- class(::JObject) {
    static jclassname = "OpenGLVersionValidator";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLVersionValidator"];
    EGL_CONTEXT_CLIENT_VERSION_VALUE = 0;

    function initFields_OpenGLVersionValidator() {
        this.EGL_CONTEXT_CLIENT_VERSION_VALUE = ::jint(-1);
    }

    function jinit_OpenGLVersionValidator_0() {
        if (::OpenGLVersionValidator.jclinitstate[0] != 3) ::jclinit(::OpenGLVersionValidator);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLVersionValidator();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLVersionValidator.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLVersionValidator);
            if (!("OpenGLVersionValidator.instance" in ::jstatic)) {
                ::jstatic["OpenGLVersionValidator.instance"] <- null;
                ::jstatic["OpenGLVersionValidator.instance"] <- ::OpenGLVersionValidator().jinit_OpenGLVersionValidator_0();
            }
        }
        return ::jstatic["OpenGLVersionValidator.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLVersionValidator.jclinitstate[0] != 3) ::jclinit(::OpenGLVersionValidator);
        ::jstatic["OpenGLVersionValidator.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLVersionValidator, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLVersionValidator.staticGet_instance();
    }
    

    function isGL31OrHigher_0() {
        return false;
    }
    

    function isAvailable_1(glVersionRequired) {
        return false;
    }
    

    function setShaderComposite_2(shaderComposite, anyType) {
    }
}



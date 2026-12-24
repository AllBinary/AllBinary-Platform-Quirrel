/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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

::OpenGLCapabilities <- class(::JObject) {
    static jclassname = "OpenGLCapabilities";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLCapabilities"];
    CUSTOM_GL_SURFACE_VIEW = false;
    VERSION_1_0 = null;
    VERSION_1_1 = null;
    VERSION_2_0 = null;
    VERSION_3_0 = null;
    VERSION_3_1 = null;
    VERSION_3_2 = null;
    VERSION_HIGHER_THAN_EXISTS = null;
    glVersion = null;
    shaderVersion = 0;
    glInstanceVersion = null;
    maxTextureSize = 0;

    function initFields_OpenGLCapabilities() {
        this.CUSTOM_GL_SURFACE_VIEW = true;
        this.VERSION_1_0 = "1.0";
        this.VERSION_1_1 = "1.1";
        this.VERSION_2_0 = "2.0";
        this.VERSION_3_0 = "3.0";
        this.VERSION_3_1 = "3.1";
        this.VERSION_3_2 = "3.2";
        this.VERSION_HIGHER_THAN_EXISTS = "999.999";
        this.glVersion = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.shaderVersion = 0;
        this.glInstanceVersion = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.maxTextureSize = 64;
    }
    function staticGet_instance() {
        if (::OpenGLCapabilities.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLCapabilities);
            if (!("OpenGLCapabilities.instance" in ::jstatic)) {
                ::jstatic["OpenGLCapabilities.instance"] <- null;
                ::jstatic["OpenGLCapabilities.instance"] <- ::OpenGLCapabilities().jinit_OpenGLCapabilities_0();
            }
        }
        return ::jstatic["OpenGLCapabilities.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLCapabilities.jclinitstate[0] != 3) ::jclinit(::OpenGLCapabilities);
        ::jstatic["OpenGLCapabilities.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLCapabilities, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLCapabilities.staticGet_instance();
    }
    

    function jinit_OpenGLCapabilities_0() {
        if (::OpenGLCapabilities.jclinitstate[0] != 3) ::jclinit(::OpenGLCapabilities);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLCapabilities();
        return this;
    }
    

    function isInitialized_0() {
        return true;
    }
    

    function initCapabilities_1(gl) {
    }
    

    function isGlExtensionDrawTexture_0() {
        return false;
    }
    

    function getGlVersion_0() {
        return this.glVersion;
    }
    

    function isVertexBufferObjectSupport_0() {
        return false;
    }
    

    function isTextureSizeValid_1(widthAndHeight) {
        return true;
    }
}



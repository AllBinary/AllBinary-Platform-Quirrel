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

::OpenGLESImageExclusionUtil <- class(::JObject) {
    static jclassname = "OpenGLESImageExclusionUtil";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLESImageExclusionUtil"];
    EXCLUSION = null;
    list = null;

    function initFields_OpenGLESImageExclusionUtil() {
        this.EXCLUSION = "font";
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::OpenGLESImageExclusionUtil.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLESImageExclusionUtil);
            if (!("OpenGLESImageExclusionUtil.instance" in ::jstatic)) {
                ::jstatic["OpenGLESImageExclusionUtil.instance"] <- null;
                ::jstatic["OpenGLESImageExclusionUtil.instance"] <- ::OpenGLESImageExclusionUtil().jinit_OpenGLESImageExclusionUtil_0();
            }
        }
        return ::jstatic["OpenGLESImageExclusionUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLESImageExclusionUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLESImageExclusionUtil);
        ::jstatic["OpenGLESImageExclusionUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLESImageExclusionUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLESImageExclusionUtil.staticGet_instance();
    }
    

    function jinit_OpenGLESImageExclusionUtil_0() {
        if (::OpenGLESImageExclusionUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLESImageExclusionUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLESImageExclusionUtil();
        return this;
    }
    

    function isCustomScaling_1(image) {
        local imageName = ::jcall(image, "getName_0");
        local isNormalScaling = ((this.list.size_0() == 0) || ::jcall(imageName, "startsWith_1", this.EXCLUSION));
        if (isNormalScaling) {
            return false;
        } else {
            local size = this.list.size_0();
            local name = null;
            for (local index = 0; (index < size); index++) {
                name = this.list.get_1(index);
                if (::jcall(imageName, "startsWith_1", name)) {
                    isNormalScaling = true;
                }
            }
        }
        if (isNormalScaling) {
            return false;
        } else {
            return true;
        }
    }
}



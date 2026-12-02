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
    list = null;

    function initFields_OpenGLESImageExclusionUtil() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_OpenGLESImageExclusionUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLESImageExclusionUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("OpenGLESImageExclusionUtil.instance" in ::jstatic)) {
            ::jstatic["OpenGLESImageExclusionUtil.instance"] <- null;
            ::jstatic["OpenGLESImageExclusionUtil.instance"] <- ::OpenGLESImageExclusionUtil().jinit_OpenGLESImageExclusionUtil_0();
        }
        return ::jstatic["OpenGLESImageExclusionUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["OpenGLESImageExclusionUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::OpenGLESImageExclusionUtil.staticGet_instance();
    }
    

    function isCustomScaling_1(image) {
        return false;
    }
}



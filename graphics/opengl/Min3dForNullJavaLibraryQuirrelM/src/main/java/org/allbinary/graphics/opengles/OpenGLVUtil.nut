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

::OpenGLVUtil <- class(::OpenGLVUtilBase) {
    static jclassname = "OpenGLVUtil";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLVUtil"];

    function initFields_OpenGLVUtil() {
    }

    function jinit_OpenGLVUtil_0() {
        if (::OpenGLVUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLVUtil);
        ::OpenGLVUtilBase.jinit_OpenGLVUtilBase_0.call(this);
        this.initFields_OpenGLVUtil();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLVUtil.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLVUtil);
            if (!("OpenGLVUtil.instance" in ::jstatic)) {
                ::jstatic["OpenGLVUtil.instance"] <- null;
                ::jstatic["OpenGLVUtil.instance"] <- ::OpenGLVUtil().jinit_OpenGLVUtil_0();
            }
        }
        return ::jstatic["OpenGLVUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLVUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLVUtil);
        ::jstatic["OpenGLVUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLVUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLVUtil.staticGet_instance();
    }
}



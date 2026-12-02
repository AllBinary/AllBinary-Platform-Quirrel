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

::OpenGLFeatureUtil <- class(::JObject) {
    static jclassname = "OpenGLFeatureUtil";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";

    function initFields_OpenGLFeatureUtil() {
    }
    function staticGet_instance() {
        if (!("OpenGLFeatureUtil.instance" in ::jstatic)) {
            ::jstatic["OpenGLFeatureUtil.instance"] <- null;
            ::jstatic["OpenGLFeatureUtil.instance"] <- ::OpenGLFeatureUtil().jinit_OpenGLFeatureUtil_0();
        }
        return ::jstatic["OpenGLFeatureUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["OpenGLFeatureUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::OpenGLFeatureUtil.staticGet_instance();
    }
    

    function jinit_OpenGLFeatureUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLFeatureUtil();
        return this;
    }
    

    function isAnyThreed_0() {
        return false;
    }
}



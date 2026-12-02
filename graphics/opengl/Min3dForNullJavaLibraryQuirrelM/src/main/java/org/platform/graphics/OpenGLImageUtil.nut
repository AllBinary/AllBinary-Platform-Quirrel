// Generated Code Do Not Modify
// package org.platform.graphics

::OpenGLImageUtil <- class(::OpenGLImageUtilBase) {
    static jclassname = "OpenGLImageUtil";
    static jpackage = "org.platform.graphics";
    static jinterfaces = " ";

    function initFields_OpenGLImageUtil() {
    }

    function jinit_OpenGLImageUtil_0() {
        ::OpenGLImageUtilBase.jinit_OpenGLImageUtilBase_0.call(this);
        this.initFields_OpenGLImageUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("OpenGLImageUtil.instance" in ::jstatic)) {
            ::jstatic["OpenGLImageUtil.instance"] <- null;
            ::jstatic["OpenGLImageUtil.instance"] <- ::OpenGLImageUtil().jinit_OpenGLImageUtil_0();
        }
        return ::jstatic["OpenGLImageUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["OpenGLImageUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::OpenGLImageUtil.staticGet_instance();
    }
}



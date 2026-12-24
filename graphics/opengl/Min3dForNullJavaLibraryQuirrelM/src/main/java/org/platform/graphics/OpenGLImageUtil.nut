// Generated Code Do Not Modify
// package org.platform.graphics

::OpenGLImageUtil <- class(::OpenGLImageUtilBase) {
    static jclassname = "OpenGLImageUtil";
    static jpackage = "org.platform.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLImageUtil"];

    function initFields_OpenGLImageUtil() {
    }

    function jinit_OpenGLImageUtil_0() {
        if (::OpenGLImageUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLImageUtil);
        ::OpenGLImageUtilBase.jinit_OpenGLImageUtilBase_0.call(this);
        this.initFields_OpenGLImageUtil();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLImageUtil.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLImageUtil);
            if (!("OpenGLImageUtil.instance" in ::jstatic)) {
                ::jstatic["OpenGLImageUtil.instance"] <- null;
                ::jstatic["OpenGLImageUtil.instance"] <- ::OpenGLImageUtil().jinit_OpenGLImageUtil_0();
            }
        }
        return ::jstatic["OpenGLImageUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLImageUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLImageUtil);
        ::jstatic["OpenGLImageUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLImageUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLImageUtil.staticGet_instance();
    }
}



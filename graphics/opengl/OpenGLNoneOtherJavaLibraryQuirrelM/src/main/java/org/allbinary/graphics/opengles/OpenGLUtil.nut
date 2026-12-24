// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

::OpenGLUtil <- class(::JObject) {
    static jclassname = "OpenGLUtil";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLUtil"];

    function initFields_OpenGLUtil() {
    }

    function jinit_OpenGLUtil_0() {
        if (::OpenGLUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLUtil();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLUtil.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLUtil);
            if (!("OpenGLUtil.instance" in ::jstatic)) {
                ::jstatic["OpenGLUtil.instance"] <- null;
                ::jstatic["OpenGLUtil.instance"] <- ::OpenGLUtil().jinit_OpenGLUtil_0();
            }
        }
        return ::jstatic["OpenGLUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLUtil);
        ::jstatic["OpenGLUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLUtil.staticGet_instance();
    }
    

    function addImage_1(image) {
        return image;
    }
    

    function clear_0() {
    }
    

    function addRunnable_1(runnable) {
    }
}



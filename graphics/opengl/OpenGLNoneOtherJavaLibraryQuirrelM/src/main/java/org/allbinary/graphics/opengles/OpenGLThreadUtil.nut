// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

::OpenGLThreadUtil <- class(::JObject) {
    static jclassname = "OpenGLThreadUtil";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLThreadUtil"];

    function initFields_OpenGLThreadUtil() {
    }

    function jinit_OpenGLThreadUtil_0() {
        if (::OpenGLThreadUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLThreadUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLThreadUtil();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLThreadUtil.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLThreadUtil);
            if (!("OpenGLThreadUtil.instance" in ::jstatic)) {
                ::jstatic["OpenGLThreadUtil.instance"] <- null;
                ::jstatic["OpenGLThreadUtil.instance"] <- ::OpenGLThreadUtil().jinit_OpenGLThreadUtil_0();
            }
        }
        return ::jstatic["OpenGLThreadUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLThreadUtil.jclinitstate[0] != 3) ::jclinit(::OpenGLThreadUtil);
        ::jstatic["OpenGLThreadUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLThreadUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLThreadUtil.staticGet_instance();
    }
    

    function set_1(glSurfaceView) {
    }
    

    function onPause_0() {
    }
    

    function onResume_0() {
    }
}



// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

::OpenGLThreadUtil <- class(::JObject) {
    static jclassname = "OpenGLThreadUtil";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";

    function initFields_OpenGLThreadUtil() {
    }

    function jinit_OpenGLThreadUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLThreadUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("OpenGLThreadUtil.instance" in ::jstatic)) {
            ::jstatic["OpenGLThreadUtil.instance"] <- null;
            ::jstatic["OpenGLThreadUtil.instance"] <- ::OpenGLThreadUtil().jinit_OpenGLThreadUtil_0();
        }
        return ::jstatic["OpenGLThreadUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["OpenGLThreadUtil.instance"] <- value;
        return value;
    };
    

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



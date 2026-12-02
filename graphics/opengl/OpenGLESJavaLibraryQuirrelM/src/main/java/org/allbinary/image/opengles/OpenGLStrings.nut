// Generated Code Do Not Modify
// package org.allbinary.image.opengles

::OpenGLStrings <- class(::JObject) {
    static jclassname = "OpenGLStrings";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    GL_ERROR_LABEL = null;
    SET = null;

    function initFields_OpenGLStrings() {
        this.GL_ERROR_LABEL = "GLError: ";
        this.SET = "set(GL10)";
    }

    function jinit_OpenGLStrings_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLStrings();
        return this;
    }
    function staticGet_instance() {
        if (!("OpenGLStrings.instance" in ::jstatic)) {
            ::jstatic["OpenGLStrings.instance"] <- null;
            ::jstatic["OpenGLStrings.instance"] <- ::OpenGLStrings().jinit_OpenGLStrings_0();
        }
        return ::jstatic["OpenGLStrings.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["OpenGLStrings.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::OpenGLStrings.staticGet_instance();
    }
}



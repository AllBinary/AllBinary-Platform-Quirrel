// Generated Code Do Not Modify
// package org.allbinary.image.opengles

::OpenGLStrings <- class(::JObject) {
    static jclassname = "OpenGLStrings";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLStrings"];
    GL_ERROR_LABEL = null;
    SET = null;

    function initFields_OpenGLStrings() {
        this.GL_ERROR_LABEL = "GLError: ";
        this.SET = "set(GL10)";
    }

    function jinit_OpenGLStrings_0() {
        if (::OpenGLStrings.jclinitstate[0] != 3) ::jclinit(::OpenGLStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLStrings();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLStrings.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLStrings);
            if (!("OpenGLStrings.instance" in ::jstatic)) {
                ::jstatic["OpenGLStrings.instance"] <- null;
                ::jstatic["OpenGLStrings.instance"] <- ::OpenGLStrings().jinit_OpenGLStrings_0();
            }
        }
        return ::jstatic["OpenGLStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLStrings.jclinitstate[0] != 3) ::jclinit(::OpenGLStrings);
        ::jstatic["OpenGLStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLStrings.staticGet_instance();
    }
}



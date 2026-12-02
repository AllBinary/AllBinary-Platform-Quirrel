// Generated Code Do Not Modify
// package org.allbinary.device

::OpenGLESNullGraphicsFactory <- class(::JObject) {
    static jclassname = "OpenGLESNullGraphicsFactory";
    static jpackage = "org.allbinary.device";
    static jinterfaces = " ";

    function initFields_OpenGLESNullGraphicsFactory() {
    }

    function jinit_OpenGLESNullGraphicsFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLESNullGraphicsFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("OpenGLESNullGraphicsFactory.instance" in ::jstatic)) {
            ::jstatic["OpenGLESNullGraphicsFactory.instance"] <- null;
            ::jstatic["OpenGLESNullGraphicsFactory.instance"] <- ::OpenGLESGraphics().jinit_OpenGLESGraphics_0();
        }
        return ::jstatic["OpenGLESNullGraphicsFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["OpenGLESNullGraphicsFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::OpenGLESNullGraphicsFactory.staticGet_instance();
    }
}



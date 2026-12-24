// Generated Code Do Not Modify
// package org.allbinary.device

::OpenGLESNullGraphicsFactory <- class(::JObject) {
    static jclassname = "OpenGLESNullGraphicsFactory";
    static jpackage = "org.allbinary.device";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLESNullGraphicsFactory"];

    function initFields_OpenGLESNullGraphicsFactory() {
    }

    function jinit_OpenGLESNullGraphicsFactory_0() {
        if (::OpenGLESNullGraphicsFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLESNullGraphicsFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLESNullGraphicsFactory();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLESNullGraphicsFactory.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLESNullGraphicsFactory);
            if (!("OpenGLESNullGraphicsFactory.instance" in ::jstatic)) {
                ::jstatic["OpenGLESNullGraphicsFactory.instance"] <- null;
                ::jstatic["OpenGLESNullGraphicsFactory.instance"] <- ::OpenGLESGraphics().jinit_OpenGLESGraphics_0();
            }
        }
        return ::jstatic["OpenGLESNullGraphicsFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLESNullGraphicsFactory.jclinitstate[0] != 3) ::jclinit(::OpenGLESNullGraphicsFactory);
        ::jstatic["OpenGLESNullGraphicsFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLESNullGraphicsFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLESNullGraphicsFactory.staticGet_instance();
    }
}



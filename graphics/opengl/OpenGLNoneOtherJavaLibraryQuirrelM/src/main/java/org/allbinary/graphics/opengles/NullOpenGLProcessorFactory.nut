// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

::NullOpenGLProcessorFactory <- class(::JObject) {
    static jclassname = "NullOpenGLProcessorFactory";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullOpenGLProcessorFactory"];

    function initFields_NullOpenGLProcessorFactory() {
    }

    function jinit_NullOpenGLProcessorFactory_0() {
        if (::NullOpenGLProcessorFactory.jclinitstate[0] != 3) ::jclinit(::NullOpenGLProcessorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullOpenGLProcessorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::NullOpenGLProcessorFactory.jclinitstate[0] != 3) {
            ::jclinit(::NullOpenGLProcessorFactory);
            if (!("NullOpenGLProcessorFactory.instance" in ::jstatic)) {
                ::jstatic["NullOpenGLProcessorFactory.instance"] <- null;
                ::jstatic["NullOpenGLProcessorFactory.instance"] <- ::OpenGLProcessor().jinit_OpenGLProcessor_0();
            }
        }
        return ::jstatic["NullOpenGLProcessorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::NullOpenGLProcessorFactory.jclinitstate[0] != 3) ::jclinit(::NullOpenGLProcessorFactory);
        ::jstatic["NullOpenGLProcessorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullOpenGLProcessorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NullOpenGLProcessorFactory.staticGet_instance();
    }
}



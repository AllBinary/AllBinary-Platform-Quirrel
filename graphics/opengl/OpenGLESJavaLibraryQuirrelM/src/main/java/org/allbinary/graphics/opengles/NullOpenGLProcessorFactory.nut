// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

::NullOpenGLProcessorFactory <- class(::JObject) {
    static jclassname = "NullOpenGLProcessorFactory";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";

    function initFields_NullOpenGLProcessorFactory() {
    }

    function jinit_NullOpenGLProcessorFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullOpenGLProcessorFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("NullOpenGLProcessorFactory.instance" in ::jstatic)) {
            ::jstatic["NullOpenGLProcessorFactory.instance"] <- null;
            ::jstatic["NullOpenGLProcessorFactory.instance"] <- ::OpenGLProcessor().jinit_OpenGLProcessor_0();
        }
        return ::jstatic["NullOpenGLProcessorFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["NullOpenGLProcessorFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::NullOpenGLProcessorFactory.staticGet_instance();
    }
}



// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

::EnableFacesShaderOpenGLProcessor <- class(::ObjectThreedOpenGLProcessor) {
    static jclassname = "EnableFacesShaderOpenGLProcessor";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";

    function initFields_EnableFacesShaderOpenGLProcessor() {
    }
    function staticGet_instance() {
        if (!("EnableFacesShaderOpenGLProcessor.instance" in ::jstatic)) {
            ::jstatic["EnableFacesShaderOpenGLProcessor.instance"] <- null;
            ::jstatic["EnableFacesShaderOpenGLProcessor.instance"] <- ::EnableFacesShaderOpenGLProcessor().jinit_EnableFacesShaderOpenGLProcessor_0();
        }
        return ::jstatic["EnableFacesShaderOpenGLProcessor.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["EnableFacesShaderOpenGLProcessor.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::EnableFacesShaderOpenGLProcessor.staticGet_instance();
    }
    

    function jinit_EnableFacesShaderOpenGLProcessor_0() {
        ::ObjectThreedOpenGLProcessor.jinit_ObjectThreedOpenGLProcessor_0.call(this);
        this.initFields_EnableFacesShaderOpenGLProcessor();
        return this;
    }
    

    function process_2(gl, anyType) {
    }
}



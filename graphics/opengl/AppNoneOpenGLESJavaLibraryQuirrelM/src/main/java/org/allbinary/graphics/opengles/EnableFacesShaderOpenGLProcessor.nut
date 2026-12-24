// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles

::EnableFacesShaderOpenGLProcessor <- class(::ObjectThreedOpenGLProcessor) {
    static jclassname = "EnableFacesShaderOpenGLProcessor";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "EnableFacesShaderOpenGLProcessor"];

    function initFields_EnableFacesShaderOpenGLProcessor() {
    }
    function staticGet_instance() {
        if (::EnableFacesShaderOpenGLProcessor.jclinitstate[0] != 3) {
            ::jclinit(::EnableFacesShaderOpenGLProcessor);
            if (!("EnableFacesShaderOpenGLProcessor.instance" in ::jstatic)) {
                ::jstatic["EnableFacesShaderOpenGLProcessor.instance"] <- null;
                ::jstatic["EnableFacesShaderOpenGLProcessor.instance"] <- ::EnableFacesShaderOpenGLProcessor().jinit_EnableFacesShaderOpenGLProcessor_0();
            }
        }
        return ::jstatic["EnableFacesShaderOpenGLProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::EnableFacesShaderOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::EnableFacesShaderOpenGLProcessor);
        ::jstatic["EnableFacesShaderOpenGLProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::EnableFacesShaderOpenGLProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::EnableFacesShaderOpenGLProcessor.staticGet_instance();
    }
    

    function jinit_EnableFacesShaderOpenGLProcessor_0() {
        if (::EnableFacesShaderOpenGLProcessor.jclinitstate[0] != 3) ::jclinit(::EnableFacesShaderOpenGLProcessor);
        ::ObjectThreedOpenGLProcessor.jinit_ObjectThreedOpenGLProcessor_0.call(this);
        this.initFields_EnableFacesShaderOpenGLProcessor();
        return this;
    }
    

    function process_2(gl, anyType) {
    }
}



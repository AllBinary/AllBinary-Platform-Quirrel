// Generated Code Do Not Modify
// package org.platform.opengl

::OpenGLTextureFactory <- class(::PlatformTextureBaseFactory) {
    static jclassname = "OpenGLTextureFactory";
    static jpackage = "org.platform.opengl";
    static jinterfaces = " ";
    gluUtils = null;

    function initFields_OpenGLTextureFactory() {
        this.gluUtils = ::OpenGLGLUUtils.getInstance_0();
    }
    function staticGet_instance() {
        if (!("OpenGLTextureFactory.instance" in ::jstatic)) {
            ::jstatic["OpenGLTextureFactory.instance"] <- null;
            ::jstatic["OpenGLTextureFactory.instance"] <- ::OpenGLTextureFactory().jinit_OpenGLTextureFactory_0();
        }
        return ::jstatic["OpenGLTextureFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["OpenGLTextureFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::OpenGLTextureFactory.staticGet_instance();
    }
    

    function jinit_OpenGLTextureFactory_0() {
        ::PlatformTextureBaseFactory.jinit_PlatformTextureBaseFactory_0.call(this);
        this.initFields_OpenGLTextureFactory();
        return this;
    }
    

    function load_6(gl, target, level, image, border, flip) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



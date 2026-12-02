// Generated Code Do Not Modify
// package org.allbinary.device

::OpenGLESGraphics <- class(::JObject) {
    static jclassname = "OpenGLESGraphics";
    static jpackage = "org.allbinary.device";
    static jinterfaces = " OpenGLSurfaceChangedInterface GraphicsInterface ";
    commonStrings = null;
    gl = null;

    function initFields_OpenGLESGraphics() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.gl = ::NullGL10.staticGet_NULL_GL10();
    }
    

    function jinit_OpenGLESGraphics_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLESGraphics();
        return this;
    }
    

    function updateGL_1(gl) {
    }
    

    function set_1(gl) {
    }
    

    function init_0() {
    }
    

    function update_0() {
    }
    

    function setOrthoginalMode_0() {
    }
    

    function setCameraMode_0() {
    }
    

    function getGlP_0() {
        return this.gl;
    }
    

    function setFontDebug_2(font, fontDebug) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



// Generated Code Do Not Modify
// package org.platform.opengl

::OpenGLGLUUtils <- class(::JObject) {
    static jclassname = "OpenGLGLUUtils";
    static jpackage = "org.platform.opengl";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLGLUUtils"];

    function initFields_OpenGLGLUUtils() {
    }

    function jinit_OpenGLGLUUtils_0() {
        if (::OpenGLGLUUtils.jclinitstate[0] != 3) ::jclinit(::OpenGLGLUUtils);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLGLUUtils();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLGLUUtils.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLGLUUtils);
            if (!("OpenGLGLUUtils.instance" in ::jstatic)) {
                ::jstatic["OpenGLGLUUtils.instance"] <- null;
                ::jstatic["OpenGLGLUUtils.instance"] <- ::OpenGLGLUUtils().jinit_OpenGLGLUUtils_0();
            }
        }
        return ::jstatic["OpenGLGLUUtils.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLGLUUtils.jclinitstate[0] != 3) ::jclinit(::OpenGLGLUUtils);
        ::jstatic["OpenGLGLUUtils.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLGLUUtils, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLGLUUtils.staticGet_instance();
    }
    

    function makeByteBuffer_2(bmp, flip) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    // jquirrel overload: GL10 String int int boolean OpenGLESImage int boolean
    function texImage2D_8(gl, glVersion, target, level, generateMipMap, openGLESImage, border, flip) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    // jquirrel overload: GL10 String int int boolean OpenGLBitmap int boolean
    // Quirrel: texImage2D_8 (gl, glVersion, target, level, generateMipMap, bitmap, border, flip) left out: Java overloads with the same arity and the same body as the texImage2D_8 above (Quirrel rejects a duplicate class member)
}



// Generated Code Do Not Modify
// package org.platform.opengl

::OpenGLGLU <- class(::JObject) {
    static jclassname = "OpenGLGLU";
    static jpackage = "org.platform.opengl";
    static jinterfaces = " ";
    static jclinitstate = [0, "OpenGLGLU"];

    function initFields_OpenGLGLU() {
    }

    function jinit_OpenGLGLU_0() {
        if (::OpenGLGLU.jclinitstate[0] != 3) ::jclinit(::OpenGLGLU);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLGLU();
        return this;
    }
    function staticGet_instance() {
        if (::OpenGLGLU.jclinitstate[0] != 3) {
            ::jclinit(::OpenGLGLU);
            if (!("OpenGLGLU.instance" in ::jstatic)) {
                ::jstatic["OpenGLGLU.instance"] <- null;
                ::jstatic["OpenGLGLU.instance"] <- ::OpenGLGLU().jinit_OpenGLGLU_0();
            }
        }
        return ::jstatic["OpenGLGLU.instance"];
    }
    function staticSet_instance(value) {
        if (::OpenGLGLU.jclinitstate[0] != 3) ::jclinit(::OpenGLGLU);
        ::jstatic["OpenGLGLU.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OpenGLGLU, ["instance"]);
    }
    

    function getInstance_0() {
        return ::OpenGLGLU.staticGet_instance();
    }
    

    function gluLookAt_10(gl, eyeX, eyeY, eyeZ, centerX, centerY, centerZ, upX, upY, upZ) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function gluProject_12(gl, objX, objY, objZ, model, modelOffset, project, projectOffset, view, viewOffset, win, winOffset) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function gluUnProject_12(gl, winX, winY, winZ, model, modelOffset, project, projectOffset, view, viewOffset, obj, objOffset) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function glFrustumf_7(gl, lt, rt, btm, top, zNear, zFar) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



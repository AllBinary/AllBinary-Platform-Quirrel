/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.opengles

//JOGLEToKhronosGL11
::JOGL11 <- class(::JOGL10) {
    static jclassname = "JOGL11";
    static jpackage = "org.allbinary.opengles";
    static jinterfaces = " GL11 ";
    gl11 = null;

    function initFields_JOGL11() {
        ;
    }
    

    function jinit_JOGL11_1(gl) {
        this.jinit_JOGL11_2(gl, gl);
        return this;
    }
    

    function jinit_JOGL11_2(gl, gl2) {
        ::JOGL10.jinit_JOGL10_2.call(this, gl, gl2);
        this.initFields_JOGL11();
        this.gl11 = this.getJOGLGL_0();
        return this;
    }
    

    function glBindBuffer_2(target, buffer) {
        this.gl11.glBindBuffer_2(target, buffer);
    }
    

    function glBufferData_4(target, size, data, usage) {
        this.gl11.glBufferData_4(target, size, data, usage);
    }
    

    function glBufferSubData_4(target, offset, size, data) {
        this.gl11.glBufferSubData_4(target, offset, size, data);
    }
    

    function glClipPlanef_3(plane, equation, offset) {
        this.gl11.glClipPlanef_3(plane, equation, offset);
    }
    

    function glClipPlanef_2(plane, equation) {
        this.gl11.glClipPlanef_2(plane, equation);
    }
    

    function glColor4ub_4(red, green, blue, alpha) {
        this.gl11.glColor4ub_4(red, green, blue, alpha);
    }
    

    function glColorPointer_4(size, type_, stride, offset) {
        this.gl11.glColorPointer_4(size, type_, stride, offset);
    }
    

    function glDeleteBuffers_3(n, buffers, offset) {
        this.gl11.glDeleteBuffers_3(n, buffers, offset);
    }
    

    function glDeleteBuffers_2(n, buffers) {
        this.gl11.glDeleteBuffers_2(n, buffers);
    }
    

    function glDrawElements_4(mode, count, type_, offset) {
        this.gl11.glDrawElements_4(mode, count, type_, offset);
    }
    

    function glGenBuffers_3(n, buffers, offset) {
        this.gl11.glGenBuffers_3(n, buffers, offset);
    }
    

    function glGenBuffers_2(n, buffers) {
        this.gl11.glGenBuffers_2(n, buffers);
    }
    

    function glGetBufferParameteriv_4(target, pname, params, offset) {
        this.gl11.glGetBufferParameteriv_4(target, pname, params, offset);
    }
    

    function glGetBufferParameteriv_3(target, pname, params) {
        this.gl11.glGetBufferParameteriv_3(target, pname, params);
    }
    

    function glGetClipPlanef_3(pname, eqn, offset) {
        this.gl11.glGetClipPlanef_3(pname, eqn, offset);
    }
    

    function glGetClipPlanef_2(pname, eqn) {
        this.gl11.glGetClipPlanef_2(pname, eqn);
    }
    

    function glGetFloatv_3(pname, params, offset) {
        this.gl11.glGetFloatv_3(pname, params, offset);
    }
    

    function glGetFloatv_2(pname, params) {
        this.gl11.glGetFloatv_2(pname, params);
    }
    

    function glGetLightfv_4(light, pname, params, offset) {
        this.gl11.glGetLightfv_4(light, pname, params, offset);
    }
    

    function glGetLightfv_3(light, pname, params) {
        this.gl11.glGetLightfv_3(light, pname, params);
    }
    

    function glGetMaterialfv_4(face, pname, params, offset) {
        this.gl11.glGetMaterialfv_4(face, pname, params, offset);
    }
    

    function glGetMaterialfv_3(face, pname, params) {
        this.gl11.glGetMaterialfv_3(face, pname, params);
    }
    

    function glGetTexEnviv_4(env, pname, params, offset) {
        this.gl11.glGetTexEnviv_4(env, pname, params, offset);
    }
    

    function glGetTexEnviv_3(env, pname, params) {
        this.gl11.glGetTexEnviv_3(env, pname, params);
    }
    

    function glGetTexParameterfv_4(target, pname, params, offset) {
        this.gl11.glGetTexParameterfv_4(target, pname, params, offset);
    }
    

    function glGetTexParameterfv_3(target, pname, params) {
        this.gl11.glGetTexParameterfv_3(target, pname, params);
    }
    

    function glGetTexParameteriv_4(target, pname, params, offset) {
        this.gl11.glGetTexParameteriv_4(target, pname, params, offset);
    }
    

    function glGetTexParameteriv_3(target, pname, params) {
        this.gl11.glGetTexParameteriv_3(target, pname, params);
    }
    

    function glIsBuffer_1(buffer) {
        return this.gl11.glIsBuffer_1(buffer);
    }
    

    function glIsEnabled_1(cap) {
        return this.gl11.glIsEnabled_1(cap);
    }
    

    function glIsTexture_1(texture) {
        return this.gl11.glIsTexture_1(texture);
    }
    

    function glNormalPointer_3(type_, stride, offset) {
        this.gl11.glNormalPointer_3(type_, stride, offset);
    }
    

    function glPointParameterf_2(pname, param) {
        this.gl11.glPointParameterf_2(pname, param);
    }
    

    function glPointParameterfv_3(pname, params, offset) {
        this.gl11.glPointParameterfv_3(pname, params, offset);
    }
    

    function glPointParameterfv_2(pname, params) {
        this.gl11.glPointParameterfv_2(pname, params);
    }
    

    function glTexCoordPointer_4(size, type_, stride, offset) {
        this.gl11.glTexCoordPointer_4(size, type_, stride, offset);
    }
    

    function glTexEnvi_3(target, pname, param) {
        this.gl11.glTexEnvi_3(target, pname, param);
    }
    

    function glTexEnviv_4(target, pname, params, offset) {
        this.gl11.glTexEnviv_4(target, pname, params, offset);
    }
    

    function glTexEnviv_3(target, pname, params) {
        this.gl11.glTexEnviv_3(target, pname, params);
    }
    

    function glTexParameterfv_4(target, pname, params, offset) {
        this.gl11.glTexParameterfv_4(target, pname, params, offset);
    }
    

    function glTexParameterfv_3(target, pname, params) {
        this.gl11.glTexParameterfv_3(target, pname, params);
    }
    

    function glTexParameteri_3(target, pname, param) {
        this.gl11.glTexParameteri_3(target, pname, param);
    }
    

    function glTexParameteriv_4(target, pname, params, offset) {
        this.gl11.glTexParameteriv_4(target, pname, params, offset);
    }
    

    function glTexParameteriv_3(target, pname, params) {
        this.gl11.glTexParameteriv_3(target, pname, params);
    }
    

    function glTexParameterxv_4(target, pname, params, offset) {
        this.gl11.glTexParameteriv_4(target, pname, params, offset);
    }
    

    function glVertexPointer_4(size, type_, stride, offset) {
        this.gl11.glVertexPointer_4(size, type_, stride, offset);
    }
}



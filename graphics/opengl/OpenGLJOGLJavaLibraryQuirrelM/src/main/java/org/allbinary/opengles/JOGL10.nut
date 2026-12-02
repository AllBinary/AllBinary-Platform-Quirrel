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

//JOGLEToKhronosGL10
::JOGL10 <- class(::JObject) {
    static jclassname = "JOGL10";
    static jpackage = "org.allbinary.opengles";
    static jinterfaces = " GL10 ";
    RED = null;
    GREEN = null;
    BLUE = null;
    ALPHA = null;
    PNAME = null;
    _PNAME = null;
    PARAM = null;
    PARAMS = null;
    LIGHT = null;
    FACE = null;
    TARGET = null;
    gl10 = null;
    glu = null;
    GL_LINE = 0;
    GL_QUAD_STRIP = 0;

    function initFields_JOGL10() {
        this.RED = "red: ";
        this.GREEN = " green: ";
        this.BLUE = " blue: ";
        this.ALPHA = " alpha: ";
        this.PNAME = "pname: ";
        this._PNAME = " pname: ";
        this.PARAM = " param: ";
        this.PARAMS = " params: ";
        this.LIGHT = "light: ";
        this.FACE = "face: ";
        this.TARGET = "target: ";
        ;
        ;
        ;
        ;
    }
    

    function jinit_JOGL10_2(gl, gl2) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_JOGL10();
        this.gl10 = gl2;
        this.glu = ::GLU.createGLU_1(this.gl10);
        this.GL_LINE = ::GL2.staticGet_GL_LINE();
        this.GL_QUAD_STRIP = ::GL2.staticGet_GL_QUAD_STRIP();
        return this;
    }
    

    function getJOGLGL_0() {
        return this.gl10;
    }
    

    function glActiveTexture_1(texture) {
        this.gl10.glActiveTexture_1(texture);
    }
    

    function glAlphaFunc_2(func, ref) {
        this.gl10.glAlphaFunc_2(func, ref);
    }
    

    function glBindTexture_2(target, texture) {
        this.gl10.glBindTexture_2(target, texture);
    }
    

    function glBlendFunc_2(sfactor, dfactor) {
        this.gl10.glBlendFunc_2(sfactor, dfactor);
    }
    

    function glClear_1(mask) {
        this.gl10.glClear_1(mask);
    }
    

    function glClearColor_4(red, green, blue, alpha) {
        this.gl10.glClearColor_4(red, green, blue, alpha);
    }
    

    function glClearDepthf_1(depth) {
        this.gl10.glClearDepthf_1(depth);
    }
    

    function glClearStencil_1(s) {
        this.gl10.glClearStencil_1(s);
    }
    

    function glClientActiveTexture_1(texture) {
        this.gl10.glClientActiveTexture_1(texture);
    }
    

    function glColor4f_4(red, green, blue, alpha) {
        this.gl10.glColor4f_4(red, green, blue, alpha);
    }
    

    function glColorMask_4(red, green, blue, alpha) {
        this.gl10.glColorMask_4(red, green, blue, alpha);
    }
    

    function glColorPointer_4(size, type_, stride, pointer) {
        this.gl10.glColorPointer_4(size, type_, stride, pointer);
    }
    

    function glCompressedTexImage2D_8(target, level, internalformat, width, height, border, imageSize, data) {
        this.gl10.glCompressedTexImage2D_8(target, level, internalformat, width, height, border, imageSize, data);
    }
    

    function glCompressedTexSubImage2D_9(target, level, xoffset, yoffset, width, height, format, imageSize, data) {
        this.gl10.glCompressedTexSubImage2D_9(target, level, xoffset, yoffset, width, height, format, imageSize, data);
    }
    

    function glCopyTexImage2D_8(target, level, internalformat, x, y, width, height, border) {
        this.gl10.glCopyTexImage2D_8(target, level, internalformat, x, y, width, height, border);
    }
    

    function glCopyTexSubImage2D_8(target, level, xoffset, yoffset, x, y, width, height) {
        this.gl10.glCopyTexSubImage2D_8(target, level, xoffset, yoffset, x, y, width, height);
    }
    

    function glCullFace_1(mode) {
        this.gl10.glCullFace_1(mode);
    }
    

    function glDeleteTextures_3(n, textures, offset) {
        this.gl10.glDeleteTextures_3(n, textures, offset);
    }
    

    function glDeleteTextures_2(n, textures) {
        this.gl10.glDeleteTextures_2(n, textures);
    }
    

    function glDepthFunc_1(func) {
        this.gl10.glDepthFunc_1(func);
    }
    

    function glDepthMask_1(flag) {
        this.gl10.glDepthMask_1(flag);
    }
    

    function glDepthRangef_2(zNear, zFar) {
        this.gl10.glDepthRangef_2(zNear, zFar);
    }
    

    function glDisable_1(cap) {
        this.gl10.glDisable_1(cap);
    }
    

    function glDisableClientState_1(array_) {
        this.gl10.glDisableClientState_1(array_);
    }
    

    function glDrawArrays_3(mode, first, count) {
        this.gl10.glDrawArrays_3(mode, first, count);
    }
    

    function glDrawElements_4(mode, count, type_, indices) {
        this.gl10.glDrawElements_4(mode, count, type_, indices);
    }
    

    function glEnable_1(cap) {
        this.gl10.glEnable_1(cap);
    }
    

    function glEnableClientState_1(array_) {
        this.gl10.glEnableClientState_1(array_);
    }
    

    function glFinish_0() {
        this.gl10.glFinish_0();
    }
    

    function glFlush_0() {
        this.gl10.glFlush_0();
    }
    

    function glFogf_2(pname, param) {
        this.gl10.glFogf_2(pname, param);
    }
    

    function glFogfv_3(pname, params, offset) {
        this.gl10.glFogfv_3(pname, params, offset);
    }
    

    function glFogfv_2(pname, params) {
        this.gl10.glFogfv_2(pname, params);
    }
    

    function glFrontFace_1(mode) {
        this.gl10.glFrontFace_1(mode);
    }
    

    function glFrustumf_6(left, right, bottom, top, zNear, zFar) {
        this.gl10.glFrustumf_6(left, right, bottom, top, zNear, zFar);
    }
    

    function glGenTextures_3(n, textures, offset) {
        this.gl10.glGenTextures_3(n, textures, offset);
    }
    

    function glGenTextures_2(n, textures) {
        this.gl10.glGenTextures_2(n, textures);
    }
    

    function glGetError_0() {
        return this.gl10.glGetError_0();
    }
    

    function glGetIntegerv_3(pname, params, offset) {
        this.gl10.glGetIntegerv_3(pname, params, offset);
    }
    

    function glGetIntegerv_2(pname, params) {
        this.gl10.glGetIntegerv_2(pname, params);
    }
    

    function glGetString_1(name) {
        return this.gl10.glGetString_1(name);
    }
    

    function glHint_2(target, mode) {
        this.gl10.glHint_2(target, mode);
    }
    

    function glLightModelf_2(pname, param) {
        this.gl10.glLightModelf_2(pname, param);
    }
    

    function glLightModelfv_3(pname, params, offset) {
        this.gl10.glLightModelfv_3(pname, params, offset);
    }
    

    function glLightModelfv_2(pname, params) {
        this.gl10.glLightModelfv_2(pname, params);
    }
    

    function glLightf_3(light, pname, param) {
        this.gl10.glLightf_3(light, pname, param);
    }
    

    function glLightfv_4(light, pname, params, offset) {
        this.gl10.glLightfv_4(light, pname, params, offset);
    }
    

    function glLightfv_3(light, pname, params) {
        this.gl10.glLightfv_3(light, pname, params);
    }
    

    function glLineWidth_1(width) {
        this.gl10.glLineWidth_1(width);
    }
    

    function glLoadIdentity_0() {
        this.gl10.glLoadIdentity_0();
    }
    

    function glLoadMatrixf_2(m, offset) {
        this.gl10.glLoadMatrixf_2(m, offset);
    }
    

    function glLoadMatrixf_1(m) {
        this.gl10.glLoadMatrixf_1(m);
    }
    

    function glLogicOp_1(opcode) {
        this.gl10.glLogicOp_1(opcode);
    }
    

    function glMaterialf_3(face, pname, param) {
        this.gl10.glMaterialf_3(face, pname, param);
    }
    

    function glMaterialfv_4(face, pname, params, offset) {
        this.gl10.glMaterialfv_4(face, pname, params, offset);
    }
    

    function glMaterialfv_3(face, pname, params) {
        this.gl10.glMaterialfv_3(face, pname, params);
    }
    

    function glMatrixMode_1(mode) {
        this.gl10.glMatrixMode_1(mode);
    }
    

    function glMultMatrixf_2(m, offset) {
        this.gl10.glMultMatrixf_2(m, offset);
    }
    

    function glMultMatrixf_1(m) {
        this.gl10.glMultMatrixf_1(m);
    }
    

    function glMultiTexCoord4f_5(target, s, t, r, q) {
        this.gl10.glMultiTexCoord4f_5(target, s, t, r, q);
    }
    

    function glNormal3f_3(nx, ny, nz) {
        this.gl10.glNormal3f_3(nx, ny, nz);
    }
    

    function glNormalPointer_3(type_, stride, pointer) {
        this.gl10.glNormalPointer_3(type_, stride, pointer);
    }
    

    function glOrthof_6(left, right, bottom, top, zNear, zFar) {
        this.gl10.glOrthof_6(left, right, bottom, top, zNear, zFar);
    }
    

    function glPixelStorei_2(pname, param) {
        this.gl10.glPixelStorei_2(pname, param);
    }
    

    function glPointSize_1(size) {
        this.gl10.glPointSize_1(size);
    }
    

    function glPolygonOffset_2(factor, units) {
        this.gl10.glPolygonOffset_2(factor, units);
    }
    

    function glPopMatrix_0() {
        this.gl10.glPopMatrix_0();
    }
    

    function glPushMatrix_0() {
        this.gl10.glPushMatrix_0();
    }
    

    function glReadPixels_7(x, y, width, height, format, type_, pixels) {
        this.gl10.glReadPixels_7(x, y, width, height, format, type_, pixels);
    }
    

    function glRotatef_4(angle, x, y, z) {
        this.gl10.glRotatef_4(angle, x, y, z);
    }
    

    function glRotatex_4(angle, x, y, z) {
        this.gl10.glRotatef_4(angle, x, y, z);
    }
    

    function glSampleCoverage_2(value, invert) {
        this.gl10.glSampleCoverage_2(value, invert);
    }
    

    function glScalef_3(x, y, z) {
        this.gl10.glScalef_3(x, y, z);
    }
    

    function glScalex_3(x, y, z) {
        this.gl10.glScalef_3(x, y, z);
    }
    

    function glScissor_4(x, y, width, height) {
        this.gl10.glScissor_4(x, y, width, height);
    }
    

    function glShadeModel_1(mode) {
        this.gl10.glShadeModel_1(mode);
    }
    

    function glStencilFunc_3(func, ref, mask) {
        this.gl10.glStencilFunc_3(func, ref, mask);
    }
    

    function glStencilMask_1(mask) {
        this.gl10.glStencilMask_1(mask);
    }
    

    function glStencilOp_3(fail, zfail, zpass) {
        this.gl10.glStencilOp_3(fail, zfail, zpass);
    }
    

    function glTexCoordPointer_4(size, type_, stride, pointer) {
        this.gl10.glTexCoordPointer_4(size, type_, stride, pointer);
    }
    

    function glTexEnvf_3(target, pname, param) {
        this.gl10.glTexEnvf_3(target, pname, param);
    }
    

    function glTexEnvfv_4(target, pname, params, offset) {
        this.gl10.glTexEnvfv_4(target, pname, params, offset);
    }
    

    function glTexEnvfv_3(target, pname, params) {
        this.gl10.glTexEnvfv_3(target, pname, params);
    }
    

    function glTexImage2D_9(target, level, internalformat, width, height, border, format, type_, pixels) {
        this.gl10.glTexImage2D_9(target, level, internalformat, width, height, border, format, type_, pixels);
    }
    

    function glTexParameterf_3(target, pname, param) {
        this.gl10.glTexParameterf_3(target, pname, param);
    }
    

    function glTexParameteri_3(target, pname, param) {
        this.gl10.glTexParameteri_3(target, pname, param);
    }
    

    function glTexSubImage2D_9(target, level, xoffset, yoffset, width, height, format, type_, pixels) {
        this.gl10.glTexSubImage2D_9(target, level, xoffset, yoffset, width, height, format, type_, pixels);
    }
    

    function glTranslatef_3(x, y, z) {
        this.gl10.glTranslatef_3(x, y, z);
    }
    

    function glVertexPointer_4(size, type_, stride, pointer) {
        this.gl10.glVertexPointer_4(size, type_, stride, pointer);
    }
    

    function glViewport_4(x, y, width, height) {
        this.gl10.glViewport_4(x, y, width, height);
    }
    

    function glBegin_1(i) {
        this.gl10.glBegin_1(i);
    }
    

    function glEnd_0() {
        this.gl10.glEnd_0();
    }
    

    function glVertex3f_3(f, f2, f3) {
        this.gl10.glVertex3f_3(f, f2, f3);
    }
    

    function glPolygonMode_2(i, i1) {
        this.gl10.glPolygonMode_2(i, i1);
    }
}



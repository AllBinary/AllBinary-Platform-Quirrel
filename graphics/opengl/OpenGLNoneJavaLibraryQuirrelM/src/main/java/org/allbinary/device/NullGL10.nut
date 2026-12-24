/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.device

::NullGL10 <- class(::JObject) {
    static jclassname = "NullGL10";
    static jpackage = "org.allbinary.device";
    static jinterfaces = " GL10 ";
    static jclinitstate = [0, "NullGL10"];

    function initFields_NullGL10() {
    }

    function jinit_NullGL10_0() {
        if (::NullGL10.jclinitstate[0] != 3) ::jclinit(::NullGL10);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullGL10();
        return this;
    }
    function staticGet_NULL_GL10() {
        if (::NullGL10.jclinitstate[0] != 3) {
            ::jclinit(::NullGL10);
            if (!("NullGL10.NULL_GL10" in ::jstatic)) {
                ::jstatic["NullGL10.NULL_GL10"] <- null;
                ::jstatic["NullGL10.NULL_GL10"] <- ::NullGL10().jinit_NullGL10_0();
            }
        }
        return ::jstatic["NullGL10.NULL_GL10"];
    }
    function staticSet_NULL_GL10(value) {
        if (::NullGL10.jclinitstate[0] != 3) ::jclinit(::NullGL10);
        ::jstatic["NullGL10.NULL_GL10"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullGL10, ["NULL_GL10"]);
    }
    

    function glActiveTexture_1(texture) {
        return;
    }
    

    function glAlphaFunc_2(func, ref) {
        return;
    }
    

    function glBindTexture_2(target, texture) {
        return;
    }
    

    function glBlendFunc_2(sfactor, dfactor) {
        return;
    }
    

    function glClear_1(mask) {
        return;
    }
    

    function glClearColor_4(red, green, blue, alpha) {
        return;
    }
    

    function glClearDepthf_1(depth) {
        return;
    }
    

    function glClearStencil_1(s) {
        return;
    }
    

    function glClientActiveTexture_1(texture) {
        return;
    }
    

    function glColor4f_4(red, green, blue, alpha) {
        return;
    }
    

    function glColorMask_4(red, green, blue, alpha) {
        return;
    }
    

    function glColorPointer_4(size, type_, stride, pointer) {
        return;
    }
    

    function glCompressedTexImage2D_8(target, level, internalformat, width, height, border, imageSize, data) {
        return;
    }
    

    function glCompressedTexSubImage2D_9(target, level, xoffset, yoffset, width, height, format, imageSize, data) {
        return;
    }
    

    function glCopyTexImage2D_8(target, level, internalformat, x, y, width, height, border) {
        return;
    }
    

    function glCopyTexSubImage2D_8(target, level, xoffset, yoffset, x, y, width, height) {
        return;
    }
    

    function glCullFace_1(mode) {
        return;
    }
    

    function glDeleteTextures_3(n, textures, offset) {
        return;
    }
    

    function glDeleteTextures_2(n, textures) {
        return;
    }
    

    function glDepthFunc_1(func) {
        return;
    }
    

    function glDepthMask_1(flag) {
        return;
    }
    

    function glDepthRangef_2(zNear, zFar) {
        return;
    }
    

    function glDisable_1(cap) {
        return;
    }
    

    function glDisableClientState_1(array_) {
        return;
    }
    

    function glDrawArrays_3(mode, first, count) {
        return;
    }
    

    function glDrawElements_4(mode, count, type_, indices) {
        return;
    }
    

    function glEnable_1(cap) {
        return;
    }
    

    function glEnableClientState_1(array_) {
        return;
    }
    

    function glFinish_0() {
        return;
    }
    

    function glFlush_0() {
        return;
    }
    

    function glFogf_2(pname, param) {
        return;
    }
    

    function glFogfv_3(pname, params, offset) {
        return;
    }
    

    function glFogfv_2(pname, params) {
        return;
    }
    

    function glFrontFace_1(mode) {
        return;
    }
    

    function glFrustumf_6(left, right, bottom, top, zNear, zFar) {
        return;
    }
    

    function glGenTextures_3(n, textures, offset) {
        return;
    }
    

    function glGenTextures_2(n, textures) {
        return;
    }
    

    function glGetError_0() {
        return 0;
    }
    

    function glGetIntegerv_3(pname, params, offset) {
        return;
    }
    

    function glGetIntegerv_2(pname, params) {
        return;
    }
    

    function glGetString_1(name) {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function glHint_2(target, mode) {
        return;
    }
    

    function glLightModelf_2(pname, param) {
        return;
    }
    

    function glLightModelfv_3(pname, params, offset) {
        return;
    }
    

    function glLightModelfv_2(pname, params) {
        return;
    }
    

    function glLightf_3(light, pname, param) {
        return;
    }
    

    function glLightfv_4(light, pname, params, offset) {
        return;
    }
    

    function glLightfv_3(light, pname, params) {
        return;
    }
    

    function glLineWidth_1(width) {
        return;
    }
    

    function glLoadIdentity_0() {
        return;
    }
    

    function glLoadMatrixf_2(m, offset) {
        return;
    }
    

    function glLoadMatrixf_1(m) {
        return;
    }
    

    function glLogicOp_1(opcode) {
        return;
    }
    

    function glMaterialf_3(face, pname, param) {
        return;
    }
    

    function glMaterialfv_4(face, pname, params, offset) {
        return;
    }
    

    function glMaterialfv_3(face, pname, params) {
        return;
    }
    

    function glMatrixMode_1(mode) {
        return;
    }
    

    function glMultMatrixf_2(m, offset) {
        return;
    }
    

    function glMultMatrixf_1(m) {
        return;
    }
    

    function glMultiTexCoord4f_5(target, s, t, r, q) {
        return;
    }
    

    function glNormal3f_3(nx, ny, nz) {
        return;
    }
    

    function glNormalPointer_3(type_, stride, pointer) {
        return;
    }
    

    function glOrthof_6(left, right, bottom, top, zNear, zFar) {
        return;
    }
    

    function glPixelStorei_2(pname, param) {
        return;
    }
    

    function glPointSize_1(size) {
        return;
    }
    

    function glPolygonOffset_2(factor, units) {
        return;
    }
    

    function glPopMatrix_0() {
        return;
    }
    

    function glPushMatrix_0() {
        return;
    }
    

    function glReadPixels_7(x, y, width, height, format, type_, pixels) {
        return;
    }
    

    function glRotatef_4(angle, x, y, z) {
        return;
    }
    

    function glRotatex_4(angle, x, y, z) {
        return;
    }
    

    function glSampleCoverage_2(value, invert) {
        return;
    }
    

    function glScalef_3(x, y, z) {
        return;
    }
    

    function glScalex_3(x, y, z) {
        return;
    }
    

    function glScissor_4(x, y, width, height) {
        return;
    }
    

    function glShadeModel_1(mode) {
        return;
    }
    

    function glStencilFunc_3(func, ref, mask) {
        return;
    }
    

    function glStencilMask_1(mask) {
        return;
    }
    

    function glStencilOp_3(fail, zfail, zpass) {
        return;
    }
    

    function glTexCoordPointer_4(size, type_, stride, pointer) {
        return;
    }
    

    function glTexEnvf_3(target, pname, param) {
        return;
    }
    

    function glTexEnvfv_4(target, pname, params, offset) {
        return;
    }
    

    function glTexEnvfv_3(target, pname, params) {
        return;
    }
    

    function glTexImage2D_9(target, level, internalformat, width, height, border, format, type_, pixels) {
        return;
    }
    

    function glTexParameterf_3(target, pname, param) {
        return;
    }
    

    function glTexParameteri_3(target, pname, param) {
        return;
    }
    

    function glTexSubImage2D_9(target, level, xoffset, yoffset, width, height, format, type_, pixels) {
        return;
    }
    

    function glTranslatef_3(x, y, z) {
        return;
    }
    

    function glVertexPointer_4(size, type_, stride, pointer) {
        return;
    }
    

    function glViewport_4(x, y, width, height) {
        return;
    }
    

    function glBegin_1(i) {
        return;
    }
    

    function glEnd_0() {
        return;
    }
    

    function glVertex3f_3(f, f2, f3) {
        return;
    }
    

    function glPolygonMode_2(i, i1) {
        return;
    }
}



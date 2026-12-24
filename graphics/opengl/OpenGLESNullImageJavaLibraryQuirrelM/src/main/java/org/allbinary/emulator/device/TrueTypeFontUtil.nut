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
// package org.allbinary.emulator.device

::TrueTypeFontUtil <- class(::TrueTypeFontUtilBase) {
    static jclassname = "TrueTypeFontUtil";
    static jpackage = "org.allbinary.emulator.device";
    static jinterfaces = " ";
    static jclinitstate = [0, "TrueTypeFontUtil"];
    fontImage = null;

    function initFields_TrueTypeFontUtil() {
        this.fontImage = ::OpenGLESImage.staticGet_NULL_OPENGL_IMAGE();
    }
    function staticGet_instance() {
        if (::TrueTypeFontUtil.jclinitstate[0] != 3) {
            ::jclinit(::TrueTypeFontUtil);
            if (!("TrueTypeFontUtil.instance" in ::jstatic)) {
                ::jstatic["TrueTypeFontUtil.instance"] <- null;
                ::jstatic["TrueTypeFontUtil.instance"] <- ::TrueTypeFontUtil().jinit_TrueTypeFontUtil_0();
            }
        }
        return ::jstatic["TrueTypeFontUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::TrueTypeFontUtil.jclinitstate[0] != 3) ::jclinit(::TrueTypeFontUtil);
        ::jstatic["TrueTypeFontUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TrueTypeFontUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TrueTypeFontUtil.staticGet_instance();
    }
    

    function jinit_TrueTypeFontUtil_0() {
        if (::TrueTypeFontUtil.jclinitstate[0] != 3) ::jclinit(::TrueTypeFontUtil);
        ::TrueTypeFontUtilBase.jinit_TrueTypeFontUtilBase_1.call(this, 1);
        this.initFields_TrueTypeFontUtil();
        return this;
    }
    

    function getAsTextureSize_1(textureSize) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCellSize_1(cellSize) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getFontBitmap_4(filename, fontSize, cellSize, basicColor) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function saveFontAtlasAsFile_0() {
    }
    

    function getFontBitmapGL_4(gl, filename, cellSize, basicColor) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getFontWidths_2(filename, fontSize) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



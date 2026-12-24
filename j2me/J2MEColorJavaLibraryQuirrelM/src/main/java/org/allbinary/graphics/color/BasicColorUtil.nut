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
// package org.allbinary.graphics.color

::BasicColorUtil <- class(::JObject) {
    static jclassname = "BasicColorUtil";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicColorUtil"];
    ZERO_ARRAY = null;
    ALPHA = 0;
    isAlpha = false;
    ffOpaque = false;

    function initFields_BasicColorUtil() {
        this.ZERO_ARRAY = ::jnewarray(0, null);
        this.ALPHA = ::jint(0xFF000000);
        this.isAlpha = true;
        this.ffOpaque = true;
    }

    function jinit_BasicColorUtil_0() {
        if (::BasicColorUtil.jclinitstate[0] != 3) ::jclinit(::BasicColorUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicColorUtil();
        return this;
    }
    function staticGet_instance() {
        if (::BasicColorUtil.jclinitstate[0] != 3) {
            ::jclinit(::BasicColorUtil);
            if (!("BasicColorUtil.instance" in ::jstatic)) {
                ::jstatic["BasicColorUtil.instance"] <- null;
                ::jstatic["BasicColorUtil.instance"] <- ::BasicColorUtil().jinit_BasicColorUtil_0();
            }
        }
        return ::jstatic["BasicColorUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicColorUtil.jclinitstate[0] != 3) ::jclinit(::BasicColorUtil);
        ::jstatic["BasicColorUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicColorUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicColorUtil.staticGet_instance();
    }
    

    function getRGB_3(red, green, blue) {
        local value = 0;
        if (this.isAlpha) {
            if (this.ffOpaque) {
                value = this.ALPHA;
            }
        }
        value = ((::jint(red << (16 & 31))) | value);
        value = ((::jint(green << (8 & 31))) | value);
        value = (blue | value);
        return value;
    }
    

    function getARGB_4(alphaValue, r, g, b) {
        return ::jint(::jint(::jint((((::jint(alphaValue << (24 & 31))) & this.ALPHA)) + (((::jint(r << (16 & 31))) & 0x00FF0000))) + (((::jint(g << (8 & 31))) & 0x0000FF00))) + ((b & 0x000000FF)));
    }
    

    function get_2(alphaValue, color) {
        return ::jint((((::jint(alphaValue << (24 & 31))) & this.ALPHA)) + color);
    }
    

    function invert_1(color) {
        return ((::jint(0xFFFFFF - color)) | this.ALPHA);
    }
}



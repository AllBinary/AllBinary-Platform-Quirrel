/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::ColorUtil <- class(::JObject) {
    static jclassname = "ColorUtil";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";
    static jclinitstate = [0, "ColorUtil"];

    function initFields_ColorUtil() {
    }

    function jinit_ColorUtil_0() {
        if (::ColorUtil.jclinitstate[0] != 3) ::jclinit(::ColorUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ColorUtil.jclinitstate[0] != 3) {
            ::jclinit(::ColorUtil);
            if (!("ColorUtil.instance" in ::jstatic)) {
                ::jstatic["ColorUtil.instance"] <- null;
                ::jstatic["ColorUtil.instance"] <- ::ColorUtil().jinit_ColorUtil_0();
            }
        }
        return ::jstatic["ColorUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ColorUtil.jclinitstate[0] != 3) ::jclinit(::ColorUtil);
        ::jstatic["ColorUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ColorUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ColorUtil.staticGet_instance();
    }
    

    function isGreyishOrWhiteLike_1(color) {
        if ((((::Math.abs_1(::jint(color.getRed_0() - color.getGreen_0())) > 20) || (::Math.abs_1(::jint(color.getRed_0() - color.getBlue_0())) > 20)) || (::Math.abs_1(::jint(color.getGreen_0() - color.getBlue_0())) > 20))) {
            return false;
        }
        return true;
    }
    

    function isDark_1(color) {
        if ((((color.getRed_0() < 0x77) && (color.getRed_0() < 0x77)) && (color.getRed_0() < 0x77))) {
            return true;
        }
        return false;
    }
}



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
// package org.allbinary.media.image

::ImageJ2SEUtil <- class(::JObject) {
    static jclassname = "ImageJ2SEUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageJ2SEUtil"];
    TRANSPARENT_COLOR = null;

    function initFields_ImageJ2SEUtil() {
        this.TRANSPARENT_COLOR = ::Color().jinit_Color_4(0, 0, 0, 0);
    }

    function jinit_ImageJ2SEUtil_0() {
        if (::ImageJ2SEUtil.jclinitstate[0] != 3) ::jclinit(::ImageJ2SEUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageJ2SEUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ImageJ2SEUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageJ2SEUtil);
            if (!("ImageJ2SEUtil.instance" in ::jstatic)) {
                ::jstatic["ImageJ2SEUtil.instance"] <- null;
                ::jstatic["ImageJ2SEUtil.instance"] <- ::ImageJ2SEUtil().jinit_ImageJ2SEUtil_0();
            }
        }
        return ::jstatic["ImageJ2SEUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageJ2SEUtil.jclinitstate[0] != 3) ::jclinit(::ImageJ2SEUtil);
        ::jstatic["ImageJ2SEUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageJ2SEUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageJ2SEUtil.staticGet_instance();
    }
}



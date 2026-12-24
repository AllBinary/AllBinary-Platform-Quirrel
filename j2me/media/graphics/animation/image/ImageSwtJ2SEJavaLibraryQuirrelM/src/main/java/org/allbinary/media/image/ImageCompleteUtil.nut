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
// package org.allbinary.media.image

::ImageCompleteUtil <- class(::JObject) {
    static jclassname = "ImageCompleteUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageCompleteUtil"];

    function initFields_ImageCompleteUtil() {
    }

    function jinit_ImageCompleteUtil_0() {
        if (::ImageCompleteUtil.jclinitstate[0] != 3) ::jclinit(::ImageCompleteUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageCompleteUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ImageCompleteUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageCompleteUtil);
            if (!("ImageCompleteUtil.instance" in ::jstatic)) {
                ::jstatic["ImageCompleteUtil.instance"] <- null;
                ::jstatic["ImageCompleteUtil.instance"] <- ::ImageCompleteUtil().jinit_ImageCompleteUtil_0();
            }
        }
        return ::jstatic["ImageCompleteUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageCompleteUtil.jclinitstate[0] != 3) ::jclinit(::ImageCompleteUtil);
        ::jstatic["ImageCompleteUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageCompleteUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageCompleteUtil.staticGet_instance();
    }
    

    function waitForImage_2(image, name) {
    }
}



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

::ImageScaleUtil <- class(::JObject) {
    static jclassname = "ImageScaleUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageScaleUtil"];

    function initFields_ImageScaleUtil() {
    }
    function staticGet_instance() {
        if (::ImageScaleUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageScaleUtil);
            if (!("ImageScaleUtil.instance" in ::jstatic)) {
                ::jstatic["ImageScaleUtil.instance"] <- null;
                ::jstatic["ImageScaleUtil.instance"] <- ::ImageScaleUtil().jinit_ImageScaleUtil_0();
            }
        }
        return ::jstatic["ImageScaleUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageScaleUtil.jclinitstate[0] != 3) ::jclinit(::ImageScaleUtil);
        ::jstatic["ImageScaleUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageScaleUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageScaleUtil.staticGet_instance();
    }
    

    function jinit_ImageScaleUtil_0() {
        if (::ImageScaleUtil.jclinitstate[0] != 3) ::jclinit(::ImageScaleUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageScaleUtil();
        return this;
    }
    

    function createImage2_7(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached) {
        return this.createImage3_8(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true);
    }
    

    function createImage3_8(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, mutable) {
        return originalImage;
    }
}



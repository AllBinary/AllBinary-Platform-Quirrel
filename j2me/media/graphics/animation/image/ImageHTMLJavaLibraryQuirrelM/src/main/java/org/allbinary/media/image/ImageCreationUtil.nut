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

::ImageCreationUtil <- class(::JObject) {
    static jclassname = "ImageCreationUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageCreationUtil"];

    function initFields_ImageCreationUtil() {
    }
    function staticGet_instance() {
        if (::ImageCreationUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageCreationUtil);
            if (!("ImageCreationUtil.instance" in ::jstatic)) {
                ::jstatic["ImageCreationUtil.instance"] <- null;
                ::jstatic["ImageCreationUtil.instance"] <- ::ImageCreationUtil().jinit_ImageCreationUtil_0();
            }
        }
        return ::jstatic["ImageCreationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageCreationUtil.jclinitstate[0] != 3) ::jclinit(::ImageCreationUtil);
        ::jstatic["ImageCreationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageCreationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageCreationUtil.staticGet_instance();
    }
    

    function jinit_ImageCreationUtil_0() {
        if (::ImageCreationUtil.jclinitstate[0] != 3) ::jclinit(::ImageCreationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageCreationUtil();
        return this;
    }
    

    function createImageWH_2(width, height) {
        local image = ::GameFeatureImageCacheFactory.getInstance_0().get_3(::jcall(::jgetclass(this), "getName_0"), width, height);
        return image;
    }
    

    function createImage_4(width, height, maxScaleX, maxScaleY) {
        local image = ::GameFeatureImageCacheFactory.getInstance_0().get_3(::jcall(::jgetclass(this), "getName_0"), ::jint(::jd2i((::jtofloat(::jtofloat(width) * maxScaleX))) + 1), ::jint(::jd2i((::jtofloat(::jtofloat(height) * maxScaleY))) + 1));
        return image;
    }
}



/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2023 AllBinary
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

::ImageJ2MEScaleUtil <- class(::JObject) {
    static jclassname = "ImageJ2MEScaleUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageJ2MEScaleUtil"];

    function initFields_ImageJ2MEScaleUtil() {
    }
    function staticGet_instance() {
        if (::ImageJ2MEScaleUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageJ2MEScaleUtil);
            if (!("ImageJ2MEScaleUtil.instance" in ::jstatic)) {
                ::jstatic["ImageJ2MEScaleUtil.instance"] <- null;
                ::jstatic["ImageJ2MEScaleUtil.instance"] <- ::ImageJ2MEScaleUtil().jinit_ImageJ2MEScaleUtil_0();
            }
        }
        return ::jstatic["ImageJ2MEScaleUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageJ2MEScaleUtil.jclinitstate[0] != 3) ::jclinit(::ImageJ2MEScaleUtil);
        ::jstatic["ImageJ2MEScaleUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageJ2MEScaleUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageJ2MEScaleUtil.staticGet_instance();
    }
    

    function jinit_ImageJ2MEScaleUtil_0() {
        if (::ImageJ2MEScaleUtil.jclinitstate[0] != 3) ::jclinit(::ImageJ2MEScaleUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageJ2MEScaleUtil();
        return this;
    }
    

    function scaleArray_3(images, width, height) {
        for (local index = 0; (index < images.len()); index++) {
            local image = images[index];
            images[index] = ::ImageScaleUtil.getInstance_0().createImage2_7(::GameFeatureImageCacheFactory.getInstance_0(), image, ::jtofloat((::jtofloat(width) / (2.0).tofloat())), ::jtofloat(image.getWidth_0()), ::jtofloat(height), ::jtofloat(image.getHeight_0()), false);
        }
        return images;
    }
    

    function scale_3(image, width, height) {
        return ::ImageScaleUtil.getInstance_0().createImage2_7(::GameFeatureImageCacheFactory.getInstance_0(), image, ::jtofloat(width), ::jtofloat(image.getWidth_0()), ::jtofloat(height), ::jtofloat(image.getHeight_0()), false);
    }
}



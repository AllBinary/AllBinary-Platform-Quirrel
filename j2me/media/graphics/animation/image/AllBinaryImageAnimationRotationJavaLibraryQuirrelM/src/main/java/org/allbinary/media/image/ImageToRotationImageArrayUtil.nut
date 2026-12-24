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

::ImageToRotationImageArrayUtil <- class(::JObject) {
    static jclassname = "ImageToRotationImageArrayUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageToRotationImageArrayUtil"];

    function initFields_ImageToRotationImageArrayUtil() {
    }
    function staticGet_instance() {
        if (::ImageToRotationImageArrayUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageToRotationImageArrayUtil);
            if (!("ImageToRotationImageArrayUtil.instance" in ::jstatic)) {
                ::jstatic["ImageToRotationImageArrayUtil.instance"] <- null;
                ::jstatic["ImageToRotationImageArrayUtil.instance"] <- ::ImageToRotationImageArrayUtil().jinit_ImageToRotationImageArrayUtil_0();
            }
        }
        return ::jstatic["ImageToRotationImageArrayUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageToRotationImageArrayUtil.jclinitstate[0] != 3) ::jclinit(::ImageToRotationImageArrayUtil);
        ::jstatic["ImageToRotationImageArrayUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageToRotationImageArrayUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageToRotationImageArrayUtil.staticGet_instance();
    }
    

    function jinit_ImageToRotationImageArrayUtil_0() {
        if (::ImageToRotationImageArrayUtil.jclinitstate[0] != 3) ::jclinit(::ImageToRotationImageArrayUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageToRotationImageArrayUtil();
        return this;
    }
    

    function generate_3(image, angleIncrement, totalAngle) {
        local imageRotationUtil = ::ImageRotationUtil.getInstance_0();
        local totalFrames = ::jint(totalAngle / angleIncrement);
        local imageArray = ::jnewarray(totalFrames, null);
        imageArray[0] = image;
        for (local index = 1; (index < totalFrames); index++) {
            imageArray[index] = imageRotationUtil.createRotatedImage_2(image, ::jint(index * angleIncrement));
        }
        return imageArray;
    }
}



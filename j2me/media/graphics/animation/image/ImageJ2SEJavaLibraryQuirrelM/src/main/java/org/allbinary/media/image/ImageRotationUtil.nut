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

::ImageRotationUtil <- class(::JObject) {
    static jclassname = "ImageRotationUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageRotationUtil"];
    imageJ2SERotationUtil = null;

    function initFields_ImageRotationUtil() {
        this.imageJ2SERotationUtil = ::ImageJ2SERotationUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::ImageRotationUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageRotationUtil);
            if (!("ImageRotationUtil.instance" in ::jstatic)) {
                ::jstatic["ImageRotationUtil.instance"] <- null;
                ::jstatic["ImageRotationUtil.instance"] <- ::ImageRotationUtil().jinit_ImageRotationUtil_0();
            }
        }
        return ::jstatic["ImageRotationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageRotationUtil.jclinitstate[0] != 3) ::jclinit(::ImageRotationUtil);
        ::jstatic["ImageRotationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageRotationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageRotationUtil.staticGet_instance();
    }
    

    function jinit_ImageRotationUtil_0() {
        if (::ImageRotationUtil.jclinitstate[0] != 3) ::jclinit(::ImageRotationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageRotationUtil();
        return this;
    }
    

    function rotateImage_3(originalImage, image, totalAngle) {
        if (image.isMutable_0()) {
            local j2seImage = image;
            local newBufferedImage = j2seImage.getImage_0();
            local originalAwtImage = null;
            if (originalImage.isMutable_0()) {
                local originalJ2SEImage = originalImage;
                originalAwtImage = originalJ2SEImage.getImage_0();
            } else {
                local originalJ2SEImage = originalImage;
                originalAwtImage = originalJ2SEImage.getImage_0();
            }
            this.imageJ2SERotationUtil.rotateImage_3(originalAwtImage, newBufferedImage, totalAngle);
        } else {
            ::PreLogUtil.putOE_4("Not Mutable", this, "getRotatedImage", ::Exception().jinit_Exception_0());
        }
    }
    

    function createRotatedImage_2(originalImage, rotationInDegrees) {
        local image = ::ImageCreationUtil.getInstance_0().createImageWH_2(originalImage.getWidth_0(), originalImage.getHeight_0());
        if (image.isMutable_0()) {
            local originalAwtImage = null;
            if (originalImage.isMutable_0()) {
                local originalJ2SEImage = originalImage;
                originalAwtImage = originalJ2SEImage.getImage_0();
            } else {
                local originalJ2SEImage = originalImage;
                originalAwtImage = originalJ2SEImage.getImage_0();
            }
            local j2seImage = image;
            local newBufferedImage = j2seImage.getImage_0();
            local bufferedImage = this.imageJ2SERotationUtil.createRotatedImage_3(originalAwtImage, newBufferedImage, rotationInDegrees);
            return image;
        } else {
            throw ::Exception().jinit_Exception_1("Not Mutable");
        }
    }
}



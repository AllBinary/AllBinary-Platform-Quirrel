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
    logUtil = null;

    function initFields_ImageJ2MEScaleUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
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
        local scaledImages = ::jnewarray(images.len(), null);
        for (local index = images.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            scaledImages[index] = this.scale_3(images[index], width, height);
        }
        return scaledImages;
    }
    

    function scale_3(image, width, height) {
        local originalPlayNImage = null;
        if (image.isMutable_0()) {
            local originalHTMLImage = image;
            originalPlayNImage = originalHTMLImage.getImage_0();
        } else {
            local originalHTMLImage = image;
            originalPlayNImage = originalHTMLImage.getImage_0();
        }
        local scaledImage = ::Image.createImageWH_2(width, height);
        local htmlImage = scaledImage;
        local scaledPlayNImage = htmlImage.getImage_0();
        local canvas = (::PlayN.getInstance_0().graphics_0()).get_1(scaledPlayNImage);
        canvas.drawScale_9(originalPlayNImage, 0, 0, scaledImage.getWidth_0(), scaledImage.getHeight_0(), 0, 0, image.getWidth_0(), image.getHeight_0());
        return scaledImage;
    }
}



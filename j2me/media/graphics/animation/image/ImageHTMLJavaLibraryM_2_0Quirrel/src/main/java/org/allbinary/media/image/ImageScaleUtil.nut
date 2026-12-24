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
    playnUtil = null;

    function initFields_ImageScaleUtil() {
        this.playnUtil = ::HTMLPlaynUtil.getInstance_0();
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
        local scaleX = ::jtofloat((scaleDenominatorX != 0 ? scaleNominatorX / scaleDenominatorX : ::jfdiv(scaleNominatorX, scaleDenominatorX)));
        local scaleY = ::jtofloat((scaleDenominatorY != 0 ? scaleNominatorY / scaleDenominatorY : ::jfdiv(scaleNominatorY, scaleDenominatorY)));
        return this.createImage_5(imageCache, originalImage, scaleX, scaleY, cached);
    }
    

    function createImage_5(imageCache, originalImage, scaleX, scaleY, cached) {
        return this.createImageInternal_3(originalImage, scaleX, scaleY);
    }
    

    function createImageInternal_3(originalImage, scaleX, scaleY) {
        local image = ::ImageCreationUtil.getInstance_0().createImageWH_2(::jd2i((::jtofloat(::jtofloat(originalImage.getWidth_0()) * scaleX))), ::jd2i((::jtofloat(::jtofloat(originalImage.getHeight_0()) * scaleY))));
        if (image.isMutable_0()) {
            local originalPlayNImage = null;
            if (originalImage.isMutable_0()) {
                local originalHTMLImage = originalImage;
                originalPlayNImage = originalHTMLImage.getImage_0();
            } else {
                local originalHTMLImage = originalImage;
                originalPlayNImage = originalHTMLImage.getImage_0();
            }
            local htmlImage = image;
            local canvasImage = htmlImage.getImage_0();
            local canvas = this.playnUtil.getCanvas_1(canvasImage);
            canvas.drawScale_9(originalPlayNImage, 0, 0, image.getWidth_0(), image.getHeight_0(), 0, 0, originalImage.getWidth_0(), originalImage.getHeight_0());
            return image;
        } else {
            throw ::Exception().jinit_Exception_1("Not Mutable");
        }
    }
}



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
    logUtil = null;
    commonStrings = null;
    imageCopyUtil = null;
    gameFeatureFactory = null;
    features = null;
    NO_COPY = null;

    function initFields_ImageScaleUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.imageCopyUtil = ::ImageCopyUtil.getInstance_0();
        this.gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
        this.features = ::Features.getInstance_0();
        this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored";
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
        if (!this.features.isFeature_1(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF_3(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return originalImage;
        }
        local width = originalImage.getWidth_0();
        local height = originalImage.getHeight_0();
        local scaleX = ::jtofloat((scaleDenominatorX != 0 ? scaleNominatorX / scaleDenominatorX : ::jfdiv(scaleNominatorX, scaleDenominatorX)));
        local scaleY = ::jtofloat((scaleDenominatorY != 0 ? scaleNominatorY / scaleDenominatorY : ::jfdiv(scaleNominatorY, scaleDenominatorY)));
        local scaledImage = this.imageCopyUtil.createImageWH_4(originalImage, ::jd2i((::jtofloat(scaleX * ::jtofloat(width)))), ::jd2i((::jtofloat(scaleY * ::jtofloat(height)))), mutable);
        return scaledImage;
    }
    

    function scale2_8(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY) {
        this.scale_9(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, true);
    }
    

    function scale_9(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, mutable) {
        local width = originalImage.getWidth_0();
        local height = originalImage.getHeight_0();
        local scaledImage = this.imageCopyUtil.createImageWH_4(originalImage, ::jd2i((::jtofloat(scaleX * ::jtofloat(width)))), ::jd2i((::jtofloat(scaleY * ::jtofloat(height)))), mutable);
        originalImageArray[0] = scaledImage;
    }
}



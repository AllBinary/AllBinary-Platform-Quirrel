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
    imageUtil = null;
    imageJ2SEUtil = null;
    imageCreationUtil = null;

    function initFields_ImageScaleUtil() {
        this.imageUtil = ::ImageUtil.getInstance_0();
        this.imageJ2SEUtil = ::ImageJ2SEUtil.getInstance_0();
        this.imageCreationUtil = ::ImageCreationUtil.getInstance_0();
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
        local width = originalImage.getWidth_0();
        local height = originalImage.getHeight_0();
        local scaleX = ::jtofloat((scaleDenominatorX != 0 ? scaleNominatorX / scaleDenominatorX : ::jfdiv(scaleNominatorX, scaleDenominatorX)));
        local scaleY = ::jtofloat((scaleDenominatorY != 0 ? scaleNominatorY / scaleDenominatorY : ::jfdiv(scaleNominatorY, scaleDenominatorY)));
        local image = null;
        if (cached) {
            image = imageCache.get_3(::jcall(::jgetclass(this), "getName_0"), ::jd2i((::jtofloat(::jtofloat(width) * scaleX))), ::jd2i((::jtofloat(::jtofloat(height) * scaleY))));
        } else {
            image = imageCache.get_3("createImage", ::jd2i((::jtofloat(::jtofloat(width) * scaleX))), ::jd2i((::jtofloat(::jtofloat(height) * scaleY))));
        }
        this.scale_5(originalImage, image, scaleX, scaleY, true);
        return image;
    }
    

    function scale2_8(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY) {
        if (((::jtofloat(maxScaleX * ::jtofloat(originalImage.getWidth_0())) > ::jtofloat(originalImageArray[0].getWidth_0())) || (::jtofloat(maxScaleY * ::jtofloat(originalImage.getHeight_0())) > ::jtofloat(originalImageArray[0].getHeight_0())))) {
            originalImageArray[0] = this.imageCreationUtil.createImage_4(originalImage.getWidth_0(), originalImage.getHeight_0(), maxScaleX, maxScaleY);
        }
        this.scale_5(originalImage, originalImageArray[0], scaleX, scaleY, false);
    }
    

    function scale_5(originalImage, newMaxSizeImage, scaleX, scaleY, clear) {
        local bufferedImage = this.imageUtil.getBufferedImage_1(originalImage);
        local newBufferedImage = this.imageUtil.getBufferedImage_1(newMaxSizeImage);
        local at = ::AffineTransform.getScaleInstance_2(scaleX, scaleY);
        local g = newBufferedImage.createGraphics_0();
        if (clear) {
            g.setBackground_1(this.imageJ2SEUtil.TRANSPARENT_COLOR);
            g.clearRect_4(0, 0, newBufferedImage.getWidth_0(), newBufferedImage.getHeight_0());
        }
        g.drawRenderedImage_2(bufferedImage, at);
        g.dispose_0();
    }
}



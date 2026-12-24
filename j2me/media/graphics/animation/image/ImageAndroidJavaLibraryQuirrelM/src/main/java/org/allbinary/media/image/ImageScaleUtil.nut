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
    anchor = 0;
    imageBasicArrayList = null;
    scaledImageBasicArrayList = null;
    scaleXBasicArrayList = null;
    scaleYBasicArrayList = null;

    function initFields_ImageScaleUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
        this.imageBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.scaledImageBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.scaleXBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.scaleYBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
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
        local originalAndroidImage = originalImage;
        local originalBitmap = originalAndroidImage.getBitmap_0();
        local width = ::jd2i((::jtofloat(::jtofloat(originalBitmap.getWidth_0()) * scaleX)));
        local height = ::jd2i((::jtofloat(::jtofloat(originalBitmap.getHeight_0()) * scaleY)));
        local index = ::jcall(this.imageBasicArrayList, "indexOf_1", originalImage);
        local alreadyAvailable = false;
        if ((index >= 0)) {
            local scaleX2Float = this.scaleXBasicArrayList.get_1(index);
            local scaleX2 = ::jcall(scaleX2Float, "floatValue_0");
            local scaleY2Float = this.scaleYBasicArrayList.get_1(index);
            local scaleY2 = ::jcall(scaleY2Float, "floatValue_0");
            if (((scaleX2 == scaleX) && (scaleY2 == scaleY))) {
                alreadyAvailable = true;
            }
        }
        if (alreadyAvailable) {
            return this.scaledImageBasicArrayList.get_1(index);
        } else {
            local scaledImage = this.getScaledImage_7(imageCache, originalImage, scaleX, scaleY, width, height, cached);
            this.imageBasicArrayList.add_1(originalImage);
            this.scaledImageBasicArrayList.add_1(scaledImage);
            this.scaleXBasicArrayList.add_1(scaleX);
            this.scaleYBasicArrayList.add_1(scaleY);
            return scaledImage;
        }
    }
    

    function getScaledImage_7(imageCache, originalImage, scaleX, scaleY, width, height, cached) {
        local image = ::NullImage.staticGet_NULL_IMAGE();
        if (cached) {
            image = imageCache.get_3(::jcall(::jgetclass(this), "getName_0"), width, height);
        } else {
            image = imageCache.get_3(this.commonStrings.CREATE_IMAGE, width, height);
        }
        if (image.isMutable_0()) {
            local matrix = ::Matrix().jinit_Matrix_0();
            this.scale_4(image, matrix, scaleX, scaleY);
            image.getGraphics_0().drawImage_4(originalImage, 0, 0, this.anchor);
            return image;
        } else {
            throw ::Exception().jinit_Exception_1("Not Mutable");
        }
    }
    

    function scale_4(image, matrix, scaleX, scaleY) {
        matrix.setScale_2(scaleX, scaleY);
        local canvas = (image).getCanvas_0();
        ::jcall(canvas, "concat_1", matrix);
    }
}



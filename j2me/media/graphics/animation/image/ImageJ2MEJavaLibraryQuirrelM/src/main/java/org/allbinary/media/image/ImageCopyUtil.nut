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

::ImageCopyUtil <- class(::JObject) {
    static jclassname = "ImageCopyUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageCopyUtil"];
    logUtil = null;
    commonStrings = null;
    imageCreationUtil = null;
    anchor = 0;
    gameFeatureFactory = null;
    features = null;
    NO_COPY = null;

    function initFields_ImageCopyUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.imageCreationUtil = ::ImageCreationUtil.getInstance_0();
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
        this.gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
        this.features = ::Features.getInstance_0();
        this.NO_COPY = "J2ME does not need to copy images after initial loading";
    }
    function staticGet_instance() {
        if (::ImageCopyUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageCopyUtil);
            if (!("ImageCopyUtil.instance" in ::jstatic)) {
                ::jstatic["ImageCopyUtil.instance"] <- null;
                ::jstatic["ImageCopyUtil.instance"] <- ::ImageCopyUtil().jinit_ImageCopyUtil_0();
            }
        }
        return ::jstatic["ImageCopyUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageCopyUtil.jclinitstate[0] != 3) ::jclinit(::ImageCopyUtil);
        ::jstatic["ImageCopyUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageCopyUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageCopyUtil.staticGet_instance();
    }
    

    function jinit_ImageCopyUtil_0() {
        if (::ImageCopyUtil.jclinitstate[0] != 3) ::jclinit(::ImageCopyUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageCopyUtil();
        return this;
    }
    

    function createImageForRotation_1(originalImage) {
        return this.createImage_1(originalImage);
    }
    

    function createImage_1(originalImage) {
        if (!this.features.isFeature_1(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.put_4(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR, ::Exception().jinit_Exception_0());
            return originalImage;
        }
        local image = this.imageCreationUtil.createImageWH_2(originalImage.getWidth_0(), originalImage.getHeight_0());
        if (image.isMutable_0()) {
            image.getGraphics_0().drawImage_4(originalImage, 0, 0, this.anchor);
            return image;
        } else {
            throw ::Exception().jinit_Exception_1("Not Mutable");
        }
    }
    

    function createImageScale_3(originalImage, canvasScale, resize) {
        if (!this.features.isFeature_1(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.put_4(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR, ::Exception().jinit_Exception_0());
            return originalImage;
        }
        local newWidth = ::jd2i((::jtofloat(::jtofloat(originalImage.getWidth_0()) * canvasScale)));
        local newHeight = ::jd2i((::jtofloat(::jtofloat(originalImage.getHeight_0()) * canvasScale)));
        if (resize) {
            if ((newWidth < newHeight)) {
                newWidth = newHeight;
            }
            if ((newHeight < newWidth)) {
                newHeight = newWidth;
            }
        }
        local image = this.imageCreationUtil.createImageWH_2(newWidth, newHeight);
        if (image.isMutable_0()) {
            local halfWidthDelta = ((::jint(newWidth - originalImage.getWidth_0())) / 2);
            local halfHeightDelta = ((::jint(newHeight - originalImage.getHeight_0())) / 2);
            local graphics = image.getGraphics_0();
            graphics.drawImage_4(originalImage, halfWidthDelta, halfHeightDelta, this.anchor);
            return image;
        } else {
            throw ::Exception().jinit_Exception_1("Not Mutable");
        }
    }
}



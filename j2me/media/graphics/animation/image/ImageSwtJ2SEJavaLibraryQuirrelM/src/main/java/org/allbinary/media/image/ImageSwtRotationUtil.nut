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

::ImageSwtRotationUtil <- class(::JObject) {
    static jclassname = "ImageSwtRotationUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageSwtRotationUtil"];
    logUtil = null;
    commonStrings = null;
    imageUtil = null;
    gameFeatureFactory = null;
    features = null;
    NO_COPY = null;

    function initFields_ImageSwtRotationUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.imageUtil = ::ImageUtil.getInstance_0();
        this.gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
        this.features = ::Features.getInstance_0();
        this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored";
    }
    function staticGet_instance() {
        if (::ImageSwtRotationUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageSwtRotationUtil);
            if (!("ImageSwtRotationUtil.instance" in ::jstatic)) {
                ::jstatic["ImageSwtRotationUtil.instance"] <- null;
                ::jstatic["ImageSwtRotationUtil.instance"] <- ::ImageSwtRotationUtil().jinit_ImageSwtRotationUtil_0();
            }
        }
        return ::jstatic["ImageSwtRotationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageSwtRotationUtil.jclinitstate[0] != 3) ::jclinit(::ImageSwtRotationUtil);
        ::jstatic["ImageSwtRotationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageSwtRotationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageSwtRotationUtil.staticGet_instance();
    }
    

    function jinit_ImageSwtRotationUtil_0() {
        if (::ImageSwtRotationUtil.jclinitstate[0] != 3) ::jclinit(::ImageSwtRotationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageSwtRotationUtil();
        return this;
    }
    

    function getRotatedImage_2(bufferedImage, totalAngle) {
        if (!this.features.isFeature_1(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF_3(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return bufferedImage;
        }
        return bufferedImage;
    }
    

    function getRotatedImage2_4(bufferedImage, newBufferedImage, gc, angle) {
        if (!this.features.isFeature_1(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)) {
            this.logUtil.putF_3(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR);
            return bufferedImage;
        }
        return bufferedImage;
    }
    

    function rotateImage_4(originalSwtImage, newSwtImage, gc, totalAngle) {
        return this.getRotatedImage2_4(originalSwtImage, newSwtImage, gc, totalAngle);
    }
    

    function getRotatedImageSWT_4(bufferedImage, newSwtImage, gc, totalAngle) {
        return this.getRotatedImage2_4(bufferedImage, newSwtImage, gc, totalAngle);
    }
    

    function getRotatedImages_3(bufferedImage, numberOfFrames, totalAngle) {
        local bufferedImageArray = ::jnewarray(numberOfFrames, null);
        local angle = 0;
        local size = bufferedImageArray.len();
        for (local index = 0; (index < size); index++) {
            angle = ::jint((::jint(totalAngle / size)) * index);
            bufferedImageArray[index] = this.getRotatedImage_2(bufferedImage, angle);
        }
        return bufferedImageArray;
    }
    

    function createSpriteImage_1(bufferedImageArray) {
        local columns = 9;
        local rows = 0;
        local size = bufferedImageArray.len();
        if ((size < columns)) {
            columns = size;
        }
        rows = (::jint(size / columns));
        if (((size % columns) != 0)) {
            rows += (rows != 2147483647 ? 1 : -4294967295);
        }
        local firstBufferedImage = bufferedImageArray[0];
        local imageData = firstBufferedImage.getImageData_0();
        local bufferedImage = this.imageUtil.create_2(::jint(imageData.width * columns), ::jint(imageData.height * rows));
        local gc = ::GC().jinit_GC_1(bufferedImage);
        gc.setAntialias_1(::SWT.staticGet_ON());
        gc.setInterpolation_1(::SWT.staticGet_HIGH());
        local columnIndex = 0;
        local rowIndex = 0;
        local nextBufferedImage = null;
        for (local index = 0; (index < size); index++) {
            if ((((index / 9) != 0) && ((index % 9) == 0))) {
                rowIndex += (rowIndex != 2147483647 ? 1 : -4294967295);
                columnIndex = 0;
            }
            nextBufferedImage = bufferedImageArray[index];
            imageData = nextBufferedImage.getImageData_0();
            gc.drawImage_9(bufferedImage, 0, 0, bufferedImage.getBounds_0().width, bufferedImage.getBounds_0().height, ::jint(imageData.width * columnIndex), ::jint(imageData.height * rowIndex), imageData.width, imageData.height);
            columnIndex += (columnIndex != 2147483647 ? 1 : -4294967295);
        }
        gc.dispose_0();
        return bufferedImage;
    }
}



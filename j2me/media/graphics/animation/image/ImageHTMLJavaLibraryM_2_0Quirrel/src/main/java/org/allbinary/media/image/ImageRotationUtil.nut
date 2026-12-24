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
    playnUtil = null;

    function initFields_ImageRotationUtil() {
        this.playnUtil = ::HTMLPlaynUtil.getInstance_0();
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
            local htmlImage = image;
            local canvasImage = htmlImage.getImage_0();
            local canvas = this.playnUtil.getCanvas_1(canvasImage);
            canvas.save_0();
            canvas.clear_0();
            canvas.translate_2((originalImage.getWidth_0() / 2), (originalImage.getHeight_0() / 2));
            local image2 = this.rotateImageCanvasSurface_4(originalImage, image, canvas, totalAngle);
            this.drawImage_3(originalImage, image, canvas);
            canvas.restore_0();
            return image2;
        } else {
            return null;
        }
    }
    

    function rotateImageCanvasSurfaceClear_4(originalImage, image, canvasSurface, totalAngle) {
        if (image.isMutable_0()) {
            canvasSurface.translate_2((::jint(-originalImage.getWidth_0()) / 2), (::jint(-originalImage.getHeight_0()) / 2));
            canvasSurface.clear_0();
            canvasSurface.translate_2((originalImage.getWidth_0() / 2), (originalImage.getHeight_0() / 2));
            return this.rotateImageCanvasSurface_4(originalImage, image, canvasSurface, totalAngle);
        } else {
            return null;
        }
    }
    

    function rotateImageCanvasSurface_4(originalImage, image, canvasSurface, totalAngle) {
        if (image.isMutable_0()) {
            canvasSurface.rotate_1(::jtofloat(::Math.toRadians_1(totalAngle)));
            return image;
        } else {
            return null;
        }
    }
    

    function drawImage_3(originalImage, image, canvasSurface) {
        local originalPlayNImage = null;
        if (originalImage.isMutable_0()) {
            local originalHTMLImage = originalImage;
            originalPlayNImage = originalHTMLImage.getImage_0();
        } else {
            local originalHTMLImage = originalImage;
            originalPlayNImage = originalHTMLImage.getImage_0();
        }
        canvasSurface.draw_3(originalPlayNImage, (::jint(-originalImage.getWidth_0()) / 2), (::jint(-originalImage.getHeight_0()) / 2));
    }
    

    function createRotatedImage_2(originalImage, rotationInDegrees) {
        local image = ::ImageCreationUtil.getInstance_0().createImageWH_2(originalImage.getWidth_0(), originalImage.getHeight_0());
        local rotatedImage = this.rotateImage_3(originalImage, image, rotationInDegrees);
        if ((rotatedImage == null)) {
            throw ::Exception().jinit_Exception_1("Not Mutable");
        }
        return rotatedImage;
    }
}



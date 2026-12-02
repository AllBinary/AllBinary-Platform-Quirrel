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
// package org.allbinary.animation.image

::AllBinaryHTMLImageRotationAnimation <- class(::ImageBaseRotationAnimation) {
    static jclassname = "AllBinaryHTMLImageRotationAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    imageRotationUtil = null;
    imageModifierUtil = null;
    originalImage = null;
    twoImages = null;
    canvasSurfaceArray = null;
    imageToShow = null;
    bufferedImageIndex = 0;
    alphaProcessor = null;

    function initFields_AllBinaryHTMLImageRotationAnimation() {
        this.imageRotationUtil = ::ImageRotationUtil.getInstance_0();
        this.imageModifierUtil = ::ImageModifierUtil.getInstanceOrCreate_0();
        ;
        this.twoImages = ::jnewarray(2, null);
        this.canvasSurfaceArray = ::jnewarray(2, null);
        ;
        this.bufferedImageIndex = 0;
        this.alphaProcessor = ::AlphaBaseProcessor.getInstance_0();
    }
    

    function jinit_AllBinaryHTMLImageRotationAnimation_5(originalImage, image, angleInfo, totalAngle, animationBehavior) {
        ::ImageBaseRotationAnimation.jinit_ImageBaseRotationAnimation_4.call(this, image, angleInfo, totalAngle, animationBehavior);
        this.initFields_AllBinaryHTMLImageRotationAnimation();
        this.originalImage = originalImage;
        this.imageToShow = image;
        this.twoImages[0] = image;
        this.twoImages[1] = ::ImageCopyUtil.getInstance_0().createImage_1(image);
        this.canvasSurfaceArray[0] = this.getCanvasSurface_1(this.twoImages[0]);
        this.canvasSurfaceArray[1] = this.getCanvasSurface_1(this.twoImages[1]);
        return this;
    }
    

    function getCanvasSurface_1(image) {
        local htmlImage = image;
        local canvasImage = htmlImage.getImage_0();
        local playN = ::PlayN.getInstance_0();
        local htmlGraphics = playN.graphics_0();
        local canvas = htmlGraphics.get_1(canvasImage);
        canvas.translate_2(::jint(this.originalImage.getWidth_0() / 2), ::jint(this.originalImage.getHeight_0() / 2));
        return canvas;
    }
    

    function setBasicColorP_1(basicColor) {
        local changed = false;
        if (((this.getBasicColorP_0() == null) || (::jcall(this.getBasicColorP_0(), "intValue_0") != ::jcall(basicColor, "intValue_0")))) {
            changed = true;
        }
        ::ImageBaseRotationAnimation.setBasicColorP_1.call(this, basicColor);
        if (changed) {
            this.updateImage_0();
        }
    }
    

    function setAlpha_1(alpha) {
        local changed = false;
        if ((this.alphaP != alpha)) {
            changed = true;
        }
        ::ImageBaseRotationAnimation.setAlpha_1.call(this, alpha);
        if (changed) {
            this.alphaProcessor = ::AlphaProcessor.getInstance_0();
            this.updateImage_0();
        }
    }
    

    function nextRotation_0() {
        ::ImageBaseRotationAnimation.nextRotation_0.call(this);
        this.updateImage_0();
    }
    

    function previousRotation_0() {
        ::ImageBaseRotationAnimation.previousRotation_0.call(this);
        this.updateImage_0();
    }
    

    function updateImage_0() {
        local canvasSurface = this.canvasSurfaceArray[this.bufferedImageIndex];
        canvasSurface.save_0();
        this.imageRotationUtil.rotateImageCanvasSurfaceClear_4(this.originalImage, this.twoImages[this.bufferedImageIndex], canvasSurface, ::jint(::jint(this.angleInfo.getAngle_0()) + 90));
        this.alphaProcessor.setAlpha_4(this.imageModifierUtil, this.originalImage, this.twoImages[this.bufferedImageIndex], this.alphaP);
        this.imageRotationUtil.drawImage_3(this.originalImage, this.imageToShow, canvasSurface);
        canvasSurface.restore_0();
        this.swap_0();
    }
    

    function setFrame_1(index) {
        ::ImageBaseRotationAnimation.setFrame_1.call(this, index);
        this.updateImage_0();
    }
    

    function swap_0() {
        this.imageToShow = this.twoImages[this.bufferedImageIndex];
        if ((this.bufferedImageIndex == 0)) {
            this.bufferedImageIndex = 1;
        } else {
            this.bufferedImageIndex = 0;
        }
    }
    

    function paintXY_3(graphics, x, y) {
        graphics.drawImage_4(this.imageToShow, x, y, this.anchor);
    }
}



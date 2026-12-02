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

::AllBinaryJ2SEImageRotationAnimation <- class(::ImageBaseRotationAnimation) {
    static jclassname = "AllBinaryJ2SEImageRotationAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    imageRotationUtil = null;
    imageModifierUtil = null;
    realOriginalImage = null;
    originalImageArray = null;
    twoImages = null;
    imageToShow = null;
    bufferedImageIndex = 0;
    lastScaleX = 0.0;
    lastScaleY = 0.0;
    scaleX = 0.0;
    scaleY = 0.0;
    maxScaleX = 0.0;
    maxScaleY = 0.0;
    alphaProcessor = null;
    setColorProcessor = null;
    changeColorProcessor = null;
    scaleProcessor = null;

    function initFields_AllBinaryJ2SEImageRotationAnimation() {
        this.imageRotationUtil = ::ImageRotationUtil.getInstance_0();
        this.imageModifierUtil = ::ImageModifierUtil.getInstanceOrCreate_0();
        ;
        this.originalImageArray = ::jnewarray(1, null);
        this.twoImages = ::jnewarray(2, null);
        ;
        this.bufferedImageIndex = 0;
        this.lastScaleX = ::jtofloat(1.0);
        this.lastScaleY = ::jtofloat(1.0);
        this.scaleX = ::jtofloat(1.0);
        this.scaleY = ::jtofloat(1.0);
        this.maxScaleX = 0.0;
        this.maxScaleY = 0.0;
        this.alphaProcessor = ::ModifierBaseProcessor.getInstance_0();
        this.setColorProcessor = ::ModifierBaseProcessor.getInstance_0();
        this.changeColorProcessor = ::ModifierBaseProcessor.getInstance_0();
        this.scaleProcessor = ::ScaleProcessor.getInstance_0();
    }
    

    function jinit_AllBinaryJ2SEImageRotationAnimation_5(originalImage, image, angleInfo, totalAngle, animationBehavior) {
        ::ImageBaseRotationAnimation.jinit_ImageBaseRotationAnimation_4.call(this, image, angleInfo, totalAngle, animationBehavior);
        this.initFields_AllBinaryJ2SEImageRotationAnimation();
        this.realOriginalImage = originalImage;
        this.originalImageArray[0] = originalImage;
        this.imageToShow = image;
        this.twoImages[0] = image;
        this.twoImages[1] = ::ImageCopyUtil.getInstance_0().createImageForRotation_1(image);
        return this;
    }
    

    function setBasicColorP_1(basicColor) {
        local changed = false;
        if (((this.getBasicColorP_0() == null) || (::jcall(this.getBasicColorP_0(), "intValue_0") != ::jcall(basicColor, "intValue_0")))) {
            changed = true;
        }
        ::ImageBaseRotationAnimation.setBasicColorP_1.call(this, basicColor);
        if (changed) {
            this.setColorProcessor = ::SetColorProcessor.getInstance_0();
            this.updateImage_0();
        }
    }
    

    function changeBasicColor_1(basicColor) {
        local changed = false;
        if (((this.getChangeBasicColor_0() == null) || (::jcall(this.getChangeBasicColor_0(), "intValue_0") != ::jcall(basicColor, "intValue_0")))) {
            changed = true;
        }
        ::ImageBaseRotationAnimation.changeBasicColor_1.call(this, basicColor);
        if (changed) {
            this.changeColorProcessor = ::ChangeColorProcessor.getInstance_0();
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
    

    function setScale_2(scaleX, scaleY) {
        this.scaleX = scaleX;
        this.scaleY = scaleY;
        if (((this.scaleX != this.lastScaleX) || (this.scaleY != this.lastScaleY))) {
            this.scaleProcessor.update_8(this.realOriginalImage, this.originalImageArray, this.twoImages, this.bufferedImageIndex, this.scaleX, this.scaleY, this.maxScaleX, this.maxScaleY);
            this.updateImage_0();
        }
        this.lastScaleX = this.scaleX;
        this.lastScaleY = this.scaleY;
    }
    

    function setMaxScale_2(maxScaleX, maxScaleY) {
        this.maxScaleX = maxScaleX;
        this.maxScaleY = maxScaleY;
        this.scaleProcessor.update_8(this.realOriginalImage, this.originalImageArray, this.twoImages, this.bufferedImageIndex, this.scaleX, this.scaleY, this.maxScaleX, this.maxScaleY);
        this.updateImage_0();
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
        this.imageRotationUtil.rotateImage_3(this.originalImageArray[0], this.twoImages[this.bufferedImageIndex], ::jint(::jint(this.angleInfo.getAngle_0()) + 90));
        this.alphaProcessor.updateAlpha_5(this.imageModifierUtil, ::NullImage.staticGet_NULL_IMAGE(), this.twoImages[this.bufferedImageIndex], 0, this.alphaP);
        this.setColorProcessor.updateColor_5(this.imageModifierUtil, ::NullImage.staticGet_NULL_IMAGE(), this.twoImages[this.bufferedImageIndex], 0, this.basicColor);
        this.changeColorProcessor.updateColor_5(this.imageModifierUtil, ::NullImage.staticGet_NULL_IMAGE(), this.twoImages[this.bufferedImageIndex], 0, this.changeBasicColorP);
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
    

    function close_0() {
        ::ImageBaseRotationAnimation.close_0.call(this);
        local disposalUtil = ::DisposalUtil.getInstance_0();
        local size2 = this.twoImages.len();
        for (local index = 0; (index < size2); index++) {
            disposalUtil.disposeImage_1(this.twoImages[index]);
        }
        local size = this.originalImageArray.len();
        for (local index = 0; (index < size); index++) {
            disposalUtil.disposeImage_1(this.originalImageArray[index]);
        }
        disposalUtil.disposeImage_1(this.realOriginalImage);
        disposalUtil.disposeImage_1(this.imageToShow);
    }
    

    function finalize_0() {
        ::ImageBaseRotationAnimation.finalize_0.call(this);
        local disposalUtil = ::DisposalUtil.getInstance_0();
        local size2 = this.twoImages.len();
        for (local index = 0; (index < size2); index++) {
            disposalUtil.disposeImage_1(this.twoImages[index]);
        }
        local size = this.originalImageArray.len();
        for (local index = 0; (index < size); index++) {
            disposalUtil.disposeImage_1(this.originalImageArray[index]);
        }
        disposalUtil.disposeImage_1(this.realOriginalImage);
        disposalUtil.disposeImage_1(this.imageToShow);
    }
}



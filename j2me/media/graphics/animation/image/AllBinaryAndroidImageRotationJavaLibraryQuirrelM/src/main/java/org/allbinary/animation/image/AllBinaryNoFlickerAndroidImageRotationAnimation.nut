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

::AllBinaryNoFlickerAndroidImageRotationAnimation <- class(::ImageBaseRotationAnimation) {
    static jclassname = "AllBinaryNoFlickerAndroidImageRotationAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    imageModifierUtil = null;
    androidImageUtil = null;
    matrix = null;
    halfWidth = 0;
    halfHeight = 0;
    increment = 0;
    originalImage = null;
    twoImages = null;
    imageToShow = null;
    bufferedImageIndex = 0;

    function initFields_AllBinaryNoFlickerAndroidImageRotationAnimation() {
        this.imageModifierUtil = ::ImageModifierUtil.getInstanceOrCreate_0();
        this.androidImageUtil = ::AndroidImageUtil.getInstance_0();
        this.matrix = ::Matrix().jinit_Matrix_0();
        ;
        ;
        ;
        ;
        this.twoImages = ::jnewarray(2, null);
        ;
        this.bufferedImageIndex = 0;
    }
    

    function jinit_AllBinaryNoFlickerAndroidImageRotationAnimation_5(originalImage, image, angleInfo, totalAngle, animationBehavior) {
        ::ImageBaseRotationAnimation.jinit_ImageBaseRotationAnimation_4.call(this, image, angleInfo, totalAngle, animationBehavior);
        this.initFields_AllBinaryNoFlickerAndroidImageRotationAnimation();
        this.originalImage = originalImage;
        this.halfWidth = ((image.getWidth_0() >> (1 & 31)));
        this.halfHeight = ((image.getHeight_0() >> (1 & 31)));
        this.increment = (this.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0());
        this.imageToShow = image;
        this.twoImages[0] = image;
        this.twoImages[1] = ::ImageCopyUtil.getInstance_0().createImage_1(image);
        return this;
    }
    

    function setBasicColorP_1(basicColor) {
        local changed = false;
        if (((this.getBasicColorP_0() == null) || (::jcall(this.getBasicColorP_0(), "intValue_0") != ::jcall(basicColor, "intValue_0")))) {
            this.imageModifierUtil.setColor_4(this.originalImage, this.imageToShow, 0, basicColor);
            changed = true;
        }
        ::ImageBaseRotationAnimation.setBasicColorP_1.call(this, basicColor);
        if (changed) {
            this.matrix.setRotate_3(::jtofloat(0.0), ::jtofloat(this.halfWidth), ::jtofloat(this.halfHeight));
            this.updateImage_0();
        }
    }
    

    function changeBasicColor_1(basicColor) {
        this.setBasicColorP_1(basicColor);
    }
    

    function setAlpha_1(alpha) {
        local changed = false;
        if ((this.alphaP != alpha)) {
            changed = true;
        }
        ::ImageBaseRotationAnimation.setAlpha_1.call(this, alpha);
        this.imageModifierUtil.setAlpha_4(this.originalImage, this.imageToShow, 0, this.alphaP);
        if (changed) {
            this.matrix.setRotate_3(::jtofloat(0.0), ::jtofloat(this.halfWidth), ::jtofloat(this.halfHeight));
            this.updateImage_0();
        }
    }
    

    function nextRotation_0() {
        ::ImageBaseRotationAnimation.nextRotation_0.call(this);
        this.matrix.setRotate_3(::jtofloat(this.increment), ::jtofloat(this.halfWidth), ::jtofloat(this.halfHeight));
        this.updateImage_0();
    }
    

    function previousRotation_0() {
        ::ImageBaseRotationAnimation.previousRotation_0.call(this);
        this.matrix.setRotate_3(::jtofloat(-this.increment), ::jtofloat(this.halfWidth), ::jtofloat(this.halfHeight));
        this.updateImage_0();
    }
    

    function updateImage_0() {
        this.androidImageUtil.rotate_4(this.twoImages[this.bufferedImageIndex], this.originalImage, this.matrix, this.imageModifierUtil.paint);
        this.swap_0();
    }
    

    function setFrame_1(index) {
        local currentFrame = this.circularIndexUtil.getIndex_0();
        this.circularIndexUtil.setIndex_1(index);
        local newFrame = this.circularIndexUtil.getIndex_0();
        this.angleInfo.adjustAngle_1(newFrame);
        this.matrix.setRotate_3(::jtofloat(::jtofloat((::jint(newFrame - currentFrame))) * ::jtofloat(this.increment)), ::jtofloat(this.halfWidth), ::jtofloat(this.halfHeight));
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



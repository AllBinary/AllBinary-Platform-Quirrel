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

::AllBinaryFlickerAndroidImageRotationAnimation <- class(::ImageBaseRotationAnimation) {
    static jclassname = "AllBinaryFlickerAndroidImageRotationAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    imageModifierUtil = null;
    androidImageUtil = null;
    matrix = null;
    halfWidth = 0;
    halfHeight = 0;
    increment = 0;
    originalImage = null;

    function initFields_AllBinaryFlickerAndroidImageRotationAnimation() {
        this.imageModifierUtil = ::ImageModifierUtil.getInstanceOrCreate_0();
        this.androidImageUtil = ::AndroidImageUtil.getInstance_0();
        this.matrix = ::Matrix().jinit_Matrix_0();
        ;
        ;
        ;
        ;
    }
    

    function jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(originalImage, image, angleInfo, totalAngle, animationBehavior) {
        ::ImageBaseRotationAnimation.jinit_ImageBaseRotationAnimation_4.call(this, image, angleInfo, totalAngle, animationBehavior);
        this.initFields_AllBinaryFlickerAndroidImageRotationAnimation();
        this.originalImage = originalImage;
        this.halfWidth = ((image.getWidth_0() >> (1 & 31)));
        this.halfHeight = ((image.getHeight_0() >> (1 & 31)));
        this.increment = (this.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0());
        return this;
    }
    

    function setBasicColorP_1(basicColor) {
        local changed = false;
        if (((this.getBasicColorP_0() == null) || (::jcall(this.getBasicColorP_0(), "intValue_0") != ::jcall(basicColor, "intValue_0")))) {
            this.imageModifierUtil.setColor_4(this.originalImage, this.getImage_0(), 0, basicColor);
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
        this.imageModifierUtil.setAlpha_4(this.originalImage, this.getImage_0(), 0, this.alphaP);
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
        this.androidImageUtil.rotate_4(this.getImage_0(), this.originalImage, this.matrix, this.imageModifierUtil.paint);
    }
    

    function setFrame_1(index) {
        local currentFrame = this.circularIndexUtil.getIndex_0();
        this.circularIndexUtil.setIndex_1(index);
        local newFrame = this.circularIndexUtil.getIndex_0();
        this.angleInfo.adjustAngle_1(newFrame);
        this.matrix.setRotate_3(::jtofloat(::jtofloat((::jint(newFrame - currentFrame))) * ::jtofloat(this.increment)), ::jtofloat(this.halfWidth), ::jtofloat(this.halfHeight));
        this.updateImage_0();
    }
}



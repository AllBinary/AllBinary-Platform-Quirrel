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

::ImageArrayRotationAnimation <- class(::ImageArrayBaseRotationAnimation) {
    static jclassname = "ImageArrayRotationAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    expectedTotalFrames = 0;

    function initFields_ImageArrayRotationAnimation() {
        this.expectedTotalFrames = 0;
    }
    

    function createAnimation_2(anyType, animationBehavior) {
        local imageRotationAnimationInfo = anyType;
        return ::ImageArrayRotationAnimation().jinit_ImageArrayRotationAnimation_4(imageRotationAnimationInfo.getImageArray_0(), imageRotationAnimationInfo.getAngleInfoP_0(), imageRotationAnimationInfo.getTotalAngle_0(), animationBehavior);
    }
    

    function jinit_ImageArrayRotationAnimation_4(imageArray, angleInfo, totalAngle, animationBehavior) {
        ::ImageArrayBaseRotationAnimation.jinit_ImageArrayBaseRotationAnimation_3.call(this, imageArray, angleInfo, animationBehavior);
        this.initFields_ImageArrayRotationAnimation();
        this.initImageArray_3(imageArray, angleInfo, totalAngle);
        return this;
    }
    

    function initImageArray_3(imageArray, angleInfo, totalAngle) {
        this.expectedTotalFrames = ::jint(totalAngle / ::jint(this.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()));
        this.angleInfo.adjustAngle_1(0);
        if ((this.expectedTotalFrames != this.getSize_0())) {
            throw ::Exception().jinit_Exception_1("Wrong Number of Frames");
        }
    }
    

    function setImageArray_1(imageArray) {
        ::ImageArrayBaseRotationAnimation.setImageArray_1.call(this, imageArray);
        this.angleInfo.adjustAngle_1(0);
    }
}



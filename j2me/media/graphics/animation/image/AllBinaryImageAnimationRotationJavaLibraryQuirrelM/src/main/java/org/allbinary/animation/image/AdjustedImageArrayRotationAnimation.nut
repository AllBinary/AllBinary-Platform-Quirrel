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

//TWB - Adjustments should be done in the resource creation and not at the animation level
::AdjustedImageArrayRotationAnimation <- class(::ImageArrayRotationAnimation) {
    static jclassname = "AdjustedImageArrayRotationAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    dx = 0;
    dy = 0;

    function initFields_AdjustedImageArrayRotationAnimation() {
        this.dx = 0;
        this.dy = 0;
    }
    

    function createAdjustedImageArrayRotationAnimationInfo_2(anyType, animationBehavior) {
        local imageRotationAnimationInfo = anyType;
        return ::AdjustedImageArrayRotationAnimation().jinit_AdjustedImageArrayRotationAnimation_6(imageRotationAnimationInfo.getImageArray_0(), imageRotationAnimationInfo.getAngleInfoP_0(), imageRotationAnimationInfo.getTotalAngle_0(), imageRotationAnimationInfo.getDx_0(), imageRotationAnimationInfo.getDy_0(), animationBehavior);
    }
    

    function createAnimation_4(imageArray, angleInfo, totalAngle, animationBehavior) {
        return ::AdjustedImageArrayRotationAnimation().jinit_AdjustedImageArrayRotationAnimation_6(imageArray, angleInfo, totalAngle, ::jint(-((imageArray[0].getWidth_0() >> (2 & 31)))), ::jint(-((imageArray[0].getHeight_0() >> (2 & 31)))), animationBehavior);
    }
    

    function jinit_AdjustedImageArrayRotationAnimation_6(imageArray, angleInfo, totalAngle, dx, dy, animationBehavior) {
        ::ImageArrayRotationAnimation.jinit_ImageArrayRotationAnimation_4.call(this, imageArray, angleInfo, totalAngle, animationBehavior);
        this.initFields_AdjustedImageArrayRotationAnimation();
        this.init_2(dx, dy);
        return this;
    }
    

    function init_2(dx, dy) {
        this.setDx_1(dx);
        this.setDy_1(dy);
    }
    

    function paintXY_3(graphics, x, y) {
        ::ImageArrayRotationAnimation.paintXY_3.call(this, graphics, ::jint(x + this.dx), ::jint(y + this.dy));
    }
    

    function setDx_1(dx) {
        this.dx = dx;
    }
    

    function getDx_0() {
        return this.dx;
    }
    

    function setDy_1(dy) {
        this.dy = dy;
    }
    

    function getDy_0() {
        return this.dy;
    }
}



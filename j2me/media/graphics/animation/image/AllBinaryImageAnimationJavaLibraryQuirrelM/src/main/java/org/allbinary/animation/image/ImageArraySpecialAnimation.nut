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

::ImageArraySpecialAnimation <- class(::ImageArrayAnimation) {
    static jclassname = "ImageArraySpecialAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " SpecialAnimationInterface ";
    timeDelayHelper = null;
    loopCount = 0;
    loopCountTotal = 0;

    function initFields_ImageArraySpecialAnimation() {
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(270);
        this.loopCount = 0;
        this.loopCountTotal = 1;
    }
    

    function jinit_ImageArraySpecialAnimation_2(imageArray, animationBehavior) {
        ::ImageArrayAnimation.jinit_ImageArrayAnimation_2.call(this, imageArray, animationBehavior);
        this.initFields_ImageArraySpecialAnimation();
        this.reset_0();
        return this;
    }
    

    function getLoopCount_0() {
        return this.loopCount;
    }
    

    function setLastFrame_0() {
        this.circularIndexUtil.setIndex_1(::jint(this.circularIndexUtil.getSize_0() - 1));
    }
    

    function reset_0() {
        this.setFrame_1(::jint(this.getSize_0() - 1));
        this.loopCount = 0;
    }
    

    function nextFrame_0() {
        if ((this.getFrame_0() > 0)) {
            if (this.timeDelayHelper.isTime_1(::GameTickTimeDelayHelperFactory.getInstance_0().startTime)) {
                this.previousFrame_0();
                if ((this.getFrame_0() == 0)) {
                    this.loopCount += (this.loopCount != 2147483647 ? 1 : -4294967295);
                }
            }
        }
    }
    

    function isComplete_0() {
        if (((this.loopCount < this.loopCountTotal) || (this.getFrame_0() != 0))) {
            return false;
        } else {
            return true;
        }
    }
    

    function paintXY_3(graphics, x, y) {
        x = ::jint(::DisplayInfoSingleton.getInstance_0().getLastHalfWidth_0() - ((this.getImage_1(this.circularIndexUtil.getIndex_0()).getWidth_0() >> (1 & 31))));
        y = 5;
        ::ImageArrayAnimation.paintXY_3.call(this, graphics, x, y);
    }
}



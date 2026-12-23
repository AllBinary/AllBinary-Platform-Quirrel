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
// package org.allbinary.animation.image.sprite

::AllBinarySpriteRotationAnimation <- class(::HackRotationSpriteIndexedAnimation) {
    static jclassname = "AllBinarySpriteRotationAnimation";
    static jpackage = "org.allbinary.animation.image.sprite";
    static jinterfaces = " ";

    function initFields_AllBinarySpriteRotationAnimation() {
    }
    

    function jinit_AllBinarySpriteRotationAnimation_3(sprite, image, animationBehavior) {
        ::HackRotationSpriteIndexedAnimation.jinit_HackRotationSpriteIndexedAnimation_4.call(this, sprite, image, ::AngleInfo.getInstance_1(::jshort((::jint(::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE) / sprite.getRawFrameCount_0())))), animationBehavior);
        this.initFields_AllBinarySpriteRotationAnimation();
        this.angleInfo.adjustAngle_1(this.sprite.getFrame_0());
        return this;
    }
    

    function nextRotation_0() {
        this.sprite.nextFrame_0();
        this.angleInfo.adjustAngle_1(this.sprite.getFrame_0());
    }
    

    function previousRotation_0() {
        this.sprite.prevFrame_0();
        this.angleInfo.adjustAngle_1(this.sprite.getFrame_0());
    }
    

    function setFrameByDirection_1(direction) {
        local angle = this.directionUtil.getFrameAngle_1(direction);
        this.adjustFrameToAngle_1(angle);
    }
    

    function setFrameToAngle_1(angle) {
        this.adjustFrameToAngle_1(angle);
    }
    

    function setFrame_1(index) {
        this.sprite.setFrame_1(index);
        this.angleInfo.adjustAngle_1(this.getFrame_0());
    }
    

    function adjustFrameToAngle_1(angle) {
        this.adjustFrame_1(angle.getValue_0());
    }
    

    function adjustFrame_1(angle) {
        this.setFrame_1(this.frameUtil.getFrameForAngle_2(angle, ::jint(this.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())));
    }
}



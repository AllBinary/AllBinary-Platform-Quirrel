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

::HackRotationSpriteIndexedAnimation <- class(::RotationAnimation) {
    static jclassname = "HackRotationSpriteIndexedAnimation";
    static jpackage = "org.allbinary.animation.image.sprite";
    static jinterfaces = " ";
    sprite = null;
    image = null;

    function initFields_HackRotationSpriteIndexedAnimation() {
        ;
        ;
    }
    

    function jinit_HackRotationSpriteIndexedAnimation_4(sprite, image, angleInfo, animationBehavior) {
        ::RotationAnimation.jinit_RotationAnimation_3.call(this, angleInfo, ::CircularIndexUtil.createInstance_1(::jint(360 / ::jint(angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()))), animationBehavior);
        this.initFields_HackRotationSpriteIndexedAnimation();
        this.sprite = sprite;
        this.image = image;
        return this;
    }
    

    function getAnimationSize_0() {
        return this.getSize_0();
    }
    

    function paintFrame_4(g, frame, x, y) {
        this.setFrame_1(frame);
        this.paintXY_3(g, x, y);
    }
    

    function paintXY_3(g, x, y) {
        this.sprite.setPosition_2(x, y);
        this.paint_1(g);
    }
    

    function paint_1(g) {
        this.sprite.paint_1(g);
    }
    

    function nextRotation_0() {
        this.sprite.nextFrame_0();
    }
    

    function previousRotation_0() {
        this.sprite.prevFrame_0();
    }
    

    function getSize_0() {
        return this.sprite.getRawFrameCount_0();
    }
    

    function setFrame_1(frame) {
        this.sprite.setFrame_1(frame);
    }
    

    function getFrame_0() {
        return this.sprite.getFrame_0();
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
}



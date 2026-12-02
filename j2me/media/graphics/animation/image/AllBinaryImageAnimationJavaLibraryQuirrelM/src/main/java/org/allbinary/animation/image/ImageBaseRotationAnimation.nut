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

::ImageBaseRotationAnimation <- class(::RotationAnimation) {
    static jclassname = "ImageBaseRotationAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    image = null;
    anchor = 0;

    function initFields_ImageBaseRotationAnimation() {
        ;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
    }
    

    function jinit_ImageBaseRotationAnimation_4(image, angleInfo, totalAngle, animationBehavior) {
        ::RotationAnimation.jinit_RotationAnimation_3.call(this, angleInfo, ::CircularIndexUtil.createInstance_1(::jint(totalAngle / angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())), animationBehavior);
        this.initFields_ImageBaseRotationAnimation();
        this.image = image;
        return this;
    }
    

    function getAnimationSize_0() {
        return this.getSize_0();
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function paintXY_3(graphics, x, y) {
        graphics.drawImage_4(this.image, x, y, this.anchor);
    }
    

    function getImage_0() {
        return this.image;
    }
    

    function getWidth_0() {
        return this.image.getWidth_0();
    }
    

    function getHeight_0() {
        return this.image.getHeight_0();
    }
    

    function close_0() {
        ::DisposalUtil.getInstance_0().disposeImage_1(this.image);
    }
    

    function finalize_0() {
        ::DisposalUtil.getInstance_0().disposeImage_1(this.image);
    }
}



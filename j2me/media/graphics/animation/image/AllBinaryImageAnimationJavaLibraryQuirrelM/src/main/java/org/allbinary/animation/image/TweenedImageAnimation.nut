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

::TweenedImageAnimation <- class(::IndexedAnimation) {
    static jclassname = "TweenedImageAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    image = null;
    dx = 0;
    dy = 0;
    totalFrames = 0;
    circularIndexUtil = null;
    anchor = 0;

    function initFields_TweenedImageAnimation() {
        ;
        ;
        ;
        ;
        ;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
    }
    

    function jinit_TweenedImageAnimation_5(image, dx, dy, totalFrames, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_TweenedImageAnimation();
        this.image = image;
        this.dx = dx;
        this.dy = dy;
        this.totalFrames = totalFrames;
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(this.totalFrames);
        return this;
    }
    

    function getAnimationSize_0() {
        return this.getSize_0();
    }
    

    function nextFrame_0() {
        this.circularIndexUtil.next_0();
    }
    

    function previousFrame_0() {
        this.circularIndexUtil.previous_0();
    }
    

    function setFrame_1(index) {
        this.circularIndexUtil.setIndex_1(index);
    }
    

    function getFrame_0() {
        return this.circularIndexUtil.getIndex_0();
    }
    

    function getSize_0() {
        return this.totalFrames;
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function paintXY_3(graphics, x, y) {
        local frame = this.getFrame_0();
        local currentX = ::jint(this.dx * frame);
        local currentY = ::jint(this.dy * frame);
        graphics.drawImage_4(this.image, ::jint(x + currentX), ::jint(y + currentY), this.anchor);
    }
    

    function close_0() {
        ::DisposalUtil.getInstance_0().disposeImage_1(this.image);
    }
    

    function finalize_0() {
        ::DisposalUtil.getInstance_0().disposeImage_1(this.image);
    }
}



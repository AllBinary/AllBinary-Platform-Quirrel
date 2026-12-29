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

::TopToBottomImageAnimation <- class(::ImageSegmentAnimation) {
    static jclassname = "TopToBottomImageAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    currentHeight = 0;
    anchor_pTopToBottomImageAnimation = 0;

    function initFields_TopToBottomImageAnimation() {
        ;
        this.anchor_pTopToBottomImageAnimation = ::Anchor.staticGet_TOP_LEFT();
    }
    

    function jinit_TopToBottomImageAnimation_3(image, sequenceArray, animationBehavior) {
        ::ImageSegmentAnimation.jinit_ImageSegmentAnimation_3.call(this, image, sequenceArray, animationBehavior);
        this.initFields_TopToBottomImageAnimation();
        this.currentHeight = 0;
        if ((this.getSequence_0()[0] == ::jint(-1))) {
            this.setFrame_1((this.getSize_0() - 1));
        }
        return this;
    }
    

    function nextFrame_0() {
        if ((this.getSequence_0()[0] == ::jint(-1))) {
            ::ImageSegmentAnimation.previousFrame_0.call(this);
        } else {
            ::ImageSegmentAnimation.nextFrame_0.call(this);
        }
        this.update_0();
    }
    

    function previousFrame_0() {
        if ((this.getSequence_0()[0] == ::jint(-1))) {
            ::ImageSegmentAnimation.nextFrame_0.call(this);
        } else {
            ::ImageSegmentAnimation.previousFrame_0.call(this);
        }
        this.update_0();
    }
    

    function setFrame_1(index) {
        ::ImageSegmentAnimation.setFrame_1.call(this, index);
        this.update_0();
    }
    

    function update_0() {
        this.currentHeight = ((this.getDrawHeight_0() * this.getFrame_0()) / this.getSize_0());
    }
    

    function paintXY_3(graphics, x, y) {
        graphics.drawRegion_9(this.getImage_0(), this.getStartX_0(), this.getStartY_0(), this.getDrawWidth_0(), this.currentHeight, ::Sprite.staticGet_TRANS_NONE(), x, y, this.anchor_pTopToBottomImageAnimation);
    }
}



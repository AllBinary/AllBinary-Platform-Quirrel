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

::BottomToTopImageAnimation <- class(::ImageSegmentAnimation) {
    static jclassname = "BottomToTopImageAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    startHeight = 0;
    currentHeight = 0;
    anchor_pBottomToTopImageAnimation = 0;

    function initFields_BottomToTopImageAnimation() {
        ;
        ;
        this.anchor_pBottomToTopImageAnimation = ::Anchor.staticGet_TOP_LEFT();
    }
    

    function jinit_BottomToTopImageAnimation_2(image, animationBehavior) {
        ::ImageSegmentAnimation.jinit_ImageSegmentAnimation_3.call(this, image, ::PrimitiveIntUtil.getArrayInstance_0(), animationBehavior);
        this.initFields_BottomToTopImageAnimation();
        this.setFrame_1((this.getSize_0() - 1));
        return this;
    }
    

    function nextFrame_0() {
        ::ImageSegmentAnimation.previousFrame_0.call(this);
        this.update_0();
    }
    

    function previousFrame_0() {
        ::ImageSegmentAnimation.nextFrame_0.call(this);
        this.update_0();
    }
    

    function setFrame_1(index) {
        ::ImageSegmentAnimation.setFrame_1.call(this, index);
        this.update_0();
    }
    

    function update_0() {
        this.startHeight = ((this.getDrawHeight_0() * this.getFrame_0()) / this.getSize_0());
        this.currentHeight = (this.getDrawHeight_0() - this.startHeight);
    }
    

    function paintXY_3(graphics, x, y) {
        graphics.drawRegion_9(this.getImage_0(), this.getStartX_0(), this.startHeight, this.getDrawWidth_0(), this.currentHeight, ::Sprite.staticGet_TRANS_NONE(), x, ::jint(y + this.startHeight), this.anchor_pBottomToTopImageAnimation);
    }
}



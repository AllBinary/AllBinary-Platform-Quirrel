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

::ImageAnimation <- class(::IndexedAnimation) {
    static jclassname = "ImageAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    image = null;
    anchor = 0;

    function initFields_ImageAnimation() {
        ;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
    }
    

    function jinit_ImageAnimation_2(image, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_ImageAnimation();
        this.image = image;
        return this;
    }
    

    function getAnimationSize_0() {
        return this.getSize_0();
    }
    

    function nextFrame_0() {
    }
    

    function previousFrame_0() {
    }
    

    function setFrame_1(index) {
    }
    

    function getFrame_0() {
        return 0;
    }
    

    function getSize_0() {
        return 1;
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
    

    function close_0() {
        ::DisposalUtil.getInstance_0().disposeImage_1(this.image);
    }
    

    function finalize_0() {
        ::DisposalUtil.getInstance_0().disposeImage_1(this.image);
    }
}



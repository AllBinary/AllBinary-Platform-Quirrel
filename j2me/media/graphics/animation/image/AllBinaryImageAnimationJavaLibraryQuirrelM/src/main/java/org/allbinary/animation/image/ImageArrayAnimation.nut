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

::ImageArrayAnimation <- class(::IndexedAnimation) {
    static jclassname = "ImageArrayAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    imageArray = null;
    totalFrames = 0;
    circularIndexUtil = null;
    anchor = 0;

    function initFields_ImageArrayAnimation() {
        this.imageArray = ::NullImage.staticGet_NULL_IMAGE_ARRAY();
        this.totalFrames = 0;
        this.circularIndexUtil = ::CircularIndexUtil.staticGet_NULL_CIRCULAR_INDEX_UTIL();
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
    }
    

    function jinit_ImageArrayAnimation_2(imageArray, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_ImageArrayAnimation();
        this.setImageArray_1(imageArray);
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
    

    function getImage_1(index) {
        return this.imageArray[index];
    }
    

    function getImageArray_0() {
        return this.imageArray;
    }
    

    function setImageArray_1(imageArray) {
        this.imageArray = imageArray;
        this.totalFrames = imageArray.len();
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(this.totalFrames);
    }
    

    function paintXY_3(graphics, x, y) {
        graphics.drawImage_4(this.imageArray[this.circularIndexUtil.getIndex_0()], x, y, this.anchor);
    }
}



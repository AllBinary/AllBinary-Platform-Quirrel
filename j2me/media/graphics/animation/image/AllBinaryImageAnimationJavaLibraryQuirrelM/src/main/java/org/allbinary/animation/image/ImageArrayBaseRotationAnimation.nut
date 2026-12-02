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

::ImageArrayBaseRotationAnimation <- class(::RotationAnimation) {
    static jclassname = "ImageArrayBaseRotationAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    imageModifierUtil = null;
    originalImageArray = null;
    imageArray = null;
    currentImage = null;
    totalFrames = 0;
    anchor = 0;

    function initFields_ImageArrayBaseRotationAnimation() {
        this.imageModifierUtil = ::ImageModifierUtil.getInstanceOrCreate_0();
        ;
        this.imageArray = ::NullImage.staticGet_NULL_IMAGE_ARRAY();
        ;
        this.totalFrames = 0;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
    }
    

    function jinit_ImageArrayBaseRotationAnimation_3(originalImageArray, angleInfo, animationBehavior) {
        ::RotationAnimation.jinit_RotationAnimation_3.call(this, angleInfo, ::CircularIndexUtil.createInstance_1(::jint(360 / ::jint(angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()))), animationBehavior);
        this.initFields_ImageArrayBaseRotationAnimation();
        this.originalImageArray = originalImageArray;
        this.setImageArray_1(this.imageModifierUtil.getImageArray_1(originalImageArray));
        this.currentImage = this.imageArray[this.circularIndexUtil.getIndex_0()];
        return this;
    }
    

    function getAnimationSize_0() {
        return this.getSize_0();
    }
    

    function setAlpha_1(alpha) {
        if ((this.alphaP != alpha)) {
            ::RotationAnimation.setAlpha_1.call(this, alpha);
            this.imageModifierUtil.reset_0();
            local index = this.circularIndexUtil.getIndex_0();
            this.imageModifierUtil.setAlpha_4(this.originalImageArray[index], this.imageArray[index], index, this.alphaP);
        }
    }
    

    function nextRotation_0() {
        ::RotationAnimation.nextRotation_0.call(this);
        local index = this.circularIndexUtil.getIndex_0();
        this.imageModifierUtil.setAlpha_4(this.originalImageArray[index], this.imageArray[index], index, this.alphaP);
        this.currentImage = this.imageArray[index];
    }
    

    function previousRotation_0() {
        ::RotationAnimation.previousRotation_0.call(this);
        local index = this.circularIndexUtil.getIndex_0();
        this.imageModifierUtil.setAlpha_4(this.originalImageArray[index], this.imageArray[index], index, this.alphaP);
        this.currentImage = this.imageArray[index];
    }
    

    function setFrame_1(index2) {
        ::RotationAnimation.setFrame_1.call(this, index2);
        local index = this.circularIndexUtil.getIndex_0();
        this.imageModifierUtil.setAlpha_4(this.originalImageArray[index], this.imageArray[index], index, this.alphaP);
        this.currentImage = this.imageArray[index];
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function setImageArray_1(imageArray) {
        this.imageArray = imageArray;
        this.totalFrames = imageArray.len();
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(this.totalFrames);
    }
    

    function paintXY_3(graphics, x, y) {
        graphics.drawImage_4(this.currentImage, x, y, this.anchor);
    }
    

    function close_0() {
        local disposalUtil = ::DisposalUtil.getInstance_0();
        local size2 = this.imageArray.len();
        for (local index = 0; (index < size2); index++) {
            disposalUtil.disposeImage_1(this.imageArray[index]);
        }
        local size = this.originalImageArray.len();
        for (local index = 0; (index < size); index++) {
            disposalUtil.disposeImage_1(this.originalImageArray[index]);
        }
        disposalUtil.disposeImage_1(this.currentImage);
    }
    

    function finalize_0() {
        local disposalUtil = ::DisposalUtil.getInstance_0();
        local size2 = this.imageArray.len();
        for (local index = 0; (index < size2); index++) {
            disposalUtil.disposeImage_1(this.imageArray[index]);
        }
        local size = this.originalImageArray.len();
        for (local index = 0; (index < size); index++) {
            disposalUtil.disposeImage_1(this.originalImageArray[index]);
        }
        disposalUtil.disposeImage_1(this.currentImage);
    }
}



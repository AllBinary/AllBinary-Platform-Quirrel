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

::ImageSegmentAnimation <- class(::ImageAnimation) {
    static jclassname = "ImageSegmentAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    startX = 0;
    startY = 0;
    drawWidth = 0;
    drawHeight = 0;
    circularIndexUtil = null;
    sequenceArray = null;

    function initFields_ImageSegmentAnimation() {
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_ImageSegmentAnimation_3(image, sequenceArray, animationBehavior) {
        ::ImageAnimation.jinit_ImageAnimation_2.call(this, image, animationBehavior);
        this.initFields_ImageSegmentAnimation();
        this.startX = 0;
        this.startY = 0;
        this.drawWidth = this.getImage_0().getWidth_0();
        this.drawHeight = this.getImage_0().getHeight_0();
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(this.drawHeight);
        this.sequenceArray = sequenceArray;
        return this;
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
        return this.circularIndexUtil.getSize_0();
    }
    

    function setSequence_1(sequenceArray) {
        this.sequenceArray = sequenceArray;
    }
    

    function getSequence_0() {
        return this.sequenceArray;
    }
    

    function paintXY_3(graphics, x, y) {
    }
    

    function getStartX_0() {
        return this.startX;
    }
    

    function setStartX_1(startX) {
        this.startX = startX;
    }
    

    function getStartY_0() {
        return this.startY;
    }
    

    function setStartY_1(startY) {
        this.startY = startY;
    }
    

    function getDrawWidth_0() {
        return this.drawWidth;
    }
    

    function setDrawWidth_1(drawWidth) {
        this.drawWidth = drawWidth;
    }
    

    function getDrawHeight_0() {
        return this.drawHeight;
    }
    

    function setDrawHeight_1(drawHeight) {
        this.drawHeight = drawHeight;
    }
}



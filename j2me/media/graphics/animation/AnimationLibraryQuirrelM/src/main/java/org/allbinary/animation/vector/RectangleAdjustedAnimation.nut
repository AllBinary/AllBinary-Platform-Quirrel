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
// package org.allbinary.animation.vector

::RectangleAdjustedAnimation <- class(::Animation) {
    static jclassname = "RectangleAdjustedAnimation";
    static jpackage = "org.allbinary.animation.vector";
    static jinterfaces = " ColorCompositeInterface ";
    width = 0;
    height = 0;
    offsetX = 0;
    offsetY = 0;

    function initFields_RectangleAdjustedAnimation() {
        ;
        ;
        ;
        ;
    }
    

    function jinit_RectangleAdjustedAnimation_5(width, height, offsetX, offsetY, basicColor) {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_RectangleAdjustedAnimation();
        this.width = width;
        this.height = height;
        this.offsetX = offsetX;
        this.offsetY = offsetY;
        this.setBasicColorP_1(basicColor);
        return this;
    }
    

    function nextFrame_0() {
    }
    

    function paintXY_3(graphics, x, y) {
        this.basicSetColorUtil.setBasicColorP3_3(graphics, this.getBasicColorP_0(), this.getColor_0());
        graphics.drawRect_4(::jint(x + this.offsetX), ::jint(y + this.offsetY), this.width, this.height);
    }
    

    function setWidth_1(width) {
        this.width = width;
    }
    

    function setHeight_1(height) {
        this.height = height;
    }
    

    function setOffsetX_1(offsetX) {
        this.offsetX = offsetX;
    }
    

    function setOffsetY_1(offsetY) {
        this.offsetY = offsetY;
    }
    

    function getBasicColorP_0() {
        return ::Animation.getBasicColorP_0.call(this);
    }
    

    function setBasicColorP_1(basicColor) {
        ::Animation.setBasicColorP_1.call(this, basicColor);
    }
}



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

::RectangleFilledAnimation <- class(::Animation) {
    static jclassname = "RectangleFilledAnimation";
    static jpackage = "org.allbinary.animation.vector";
    static jinterfaces = " ColorCompositeInterface ";
    widthP = 0;
    heightP = 0;

    function initFields_RectangleFilledAnimation() {
        ;
        ;
    }
    

    function jinit_RectangleFilledAnimation_3(width, height, basicColor) {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_RectangleFilledAnimation();
        this.widthP = width;
        this.heightP = height;
        this.setBasicColorP_1(basicColor);
        return this;
    }
    

    function nextFrame_0() {
    }
    

    function paintXY_3(graphics, x, y) {
        this.basicSetColorUtil.setBasicColorP3_3(graphics, this.getBasicColorP_0(), this.getColor_0());
        graphics.fillRect_4(x, y, this.widthP, this.heightP);
    }
    

    function setWidth_1(width) {
        this.widthP = width;
    }
    

    function setHeight_1(height) {
        this.heightP = height;
    }
    

    function getBasicColorP_0() {
        return ::Animation.getBasicColorP_0.call(this);
    }
    

    function setBasicColorP_1(basicColor) {
        ::Animation.setBasicColorP_1.call(this, basicColor);
    }
}



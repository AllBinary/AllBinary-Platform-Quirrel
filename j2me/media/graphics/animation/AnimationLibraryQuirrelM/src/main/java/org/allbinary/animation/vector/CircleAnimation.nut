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

::CircleAnimation <- class(::Animation) {
    static jclassname = "CircleAnimation";
    static jpackage = "org.allbinary.animation.vector";
    static jinterfaces = " ColorCompositeInterface ";
    TOTAL_ANGLE = 0;
    width = 0;
    height = 0;

    function initFields_CircleAnimation() {
        this.TOTAL_ANGLE = ::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE);
        ;
        ;
    }
    

    function jinit_CircleAnimation_3(width, height, basicColor) {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_CircleAnimation();
        this.width = width;
        this.height = height;
        this.setBasicColorP_1(basicColor);
        return this;
    }
    

    function nextFrame_0() {
    }
    

    function paintXY_3(graphics, x, y) {
        this.basicSetColorUtil.setBasicColorP3_3(graphics, this.getBasicColorP_0(), this.getColor_0());
        graphics.drawArc_6(x, y, this.width, this.height, 0, this.TOTAL_ANGLE);
    }
    

    function getBasicColorP_0() {
        return ::Animation.getBasicColorP_0.call(this);
    }
    

    function setBasicColorP_1(basicColor) {
        ::Animation.setBasicColorP_1.call(this, basicColor);
    }
}



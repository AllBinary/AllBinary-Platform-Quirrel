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

::AdjustedCircleAnimation <- class(::CircleAnimation) {
    static jclassname = "AdjustedCircleAnimation";
    static jpackage = "org.allbinary.animation.vector";
    static jinterfaces = " ";
    xAdjustment = 0;
    yAdjustment = 0;

    function initFields_AdjustedCircleAnimation() {
        this.xAdjustment = 0;
        this.yAdjustment = 0;
    }
    

    function createAnimation_5(width, height, xAdjustment, yAdjustment, basicColor) {
        local adjustedCircleAnimation = ::AdjustedCircleAnimation().jinit_AdjustedCircleAnimation_3(width, height, basicColor);
        adjustedCircleAnimation.initXY_2(xAdjustment, yAdjustment);
        return adjustedCircleAnimation;
    }
    

    function createW_4(width, height, innerWidth, basicColor) {
        local adjustedCircleAnimation = ::AdjustedCircleAnimation().jinit_AdjustedCircleAnimation_3(width, height, basicColor);
        adjustedCircleAnimation.init_1(innerWidth);
        return adjustedCircleAnimation;
    }
    

    function jinit_AdjustedCircleAnimation_3(width, height, basicColor) {
        ::CircleAnimation.jinit_CircleAnimation_3.call(this, width, height, basicColor);
        this.initFields_AdjustedCircleAnimation();
        return this;
    }
    

    function initXY_2(xAdjustment, yAdjustment) {
        this.xAdjustment = xAdjustment;
        this.yAdjustment = yAdjustment;
    }
    

    function init_1(innerWidth) {
        if (::AndroidUtil.isAndroid_0()) {
            local widthPortion = (::jint((::jint((::jint(innerWidth / 3)) * 10)) / 7));
            this.xAdjustment = -((((this.width >> 1)) - widthPortion));
            this.yAdjustment = this.xAdjustment;
        } else {
            this.xAdjustment = -((((this.width >> 1)) - innerWidth));
            this.yAdjustment = this.xAdjustment;
        }
    }
    

    function paintXY_3(graphics, x, y) {
        this.basicSetColorUtil.setBasicColorP3_3(graphics, this.getBasicColorP_0(), this.getColor_0());
        graphics.drawArc_6(::jint(x + this.xAdjustment), ::jint(y + this.yAdjustment), this.width, this.height, 0, this.TOTAL_ANGLE);
    }
}



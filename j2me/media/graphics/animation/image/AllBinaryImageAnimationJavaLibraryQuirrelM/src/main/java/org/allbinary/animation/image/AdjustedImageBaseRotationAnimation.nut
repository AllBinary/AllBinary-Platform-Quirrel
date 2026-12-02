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

::AdjustedImageBaseRotationAnimation <- class(::ImageBaseRotationAnimation) {
    static jclassname = "AdjustedImageBaseRotationAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    dx = 0;
    dy = 0;

    function initFields_AdjustedImageBaseRotationAnimation() {
        this.dx = 0;
        this.dy = 0;
    }
    

    function jinit_AdjustedImageBaseRotationAnimation_6(image, angleInfo, totalAngle, dx, dy, animationBehavior) {
        ::ImageBaseRotationAnimation.jinit_ImageBaseRotationAnimation_4.call(this, image, angleInfo, totalAngle, animationBehavior);
        this.initFields_AdjustedImageBaseRotationAnimation();
        this.init_2(dx, dy);
        return this;
    }
    

    function init_2(dx, dy) {
        this.dx = dx;
        this.dy = dy;
    }
    

    function paintXY_3(graphics, x, y) {
        ::ImageBaseRotationAnimation.paintXY_3.call(this, graphics, ::jint(x + this.dx), ::jint(y + this.dy));
    }
}



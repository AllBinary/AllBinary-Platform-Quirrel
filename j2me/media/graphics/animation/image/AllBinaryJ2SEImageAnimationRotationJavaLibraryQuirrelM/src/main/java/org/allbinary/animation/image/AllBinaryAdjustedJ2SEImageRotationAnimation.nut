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

::AllBinaryAdjustedJ2SEImageRotationAnimation <- class(::AllBinaryJ2SEImageRotationAnimation) {
    static jclassname = "AllBinaryAdjustedJ2SEImageRotationAnimation";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    dx = 0;
    dy = 0;

    function initFields_AllBinaryAdjustedJ2SEImageRotationAnimation() {
        this.dx = 0;
        this.dy = 0;
    }
    

    function jinit_AllBinaryAdjustedJ2SEImageRotationAnimation_7(originalImage, image, angleInfo, totalAngle, dx, dy, animationBehavior) {
        ::AllBinaryJ2SEImageRotationAnimation.jinit_AllBinaryJ2SEImageRotationAnimation_5.call(this, originalImage, image, angleInfo, totalAngle, animationBehavior);
        this.initFields_AllBinaryAdjustedJ2SEImageRotationAnimation();
        this.init_2(dx, dy);
        return this;
    }
    

    function init_2(dx, dy) {
        this.dx = dx;
        this.dy = dy;
    }
    

    function setDx_1(dx) {
        this.dx = dx;
    }
    

    function getDx_0() {
        return this.dx;
    }
    

    function setDy_1(dy) {
        this.dy = dy;
    }
    

    function getDy_0() {
        return this.dy;
    }
    

    function paintXY_3(graphics, x, y) {
        ::AllBinaryJ2SEImageRotationAnimation.paintXY_3.call(this, graphics, ::jint(x + this.dx), ::jint(y + this.dy));
    }
}



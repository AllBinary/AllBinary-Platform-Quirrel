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
// package org.allbinary.animation

::ColorLessVectorAnimation <- class(::VectorAnimation) {
    static jclassname = "ColorLessVectorAnimation";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";

    function initFields_ColorLessVectorAnimation() {
    }
    

    function jinit_ColorLessVectorAnimation_2(currentPoints, animationBehavior) {
        ::VectorAnimation.jinit_VectorAnimation_3.call(this, currentPoints, ::BasicColorFactory.getInstance_0().WHITE, animationBehavior);
        this.initFields_ColorLessVectorAnimation();
        return this;
    }
    

    function paintXY_3(graphics, x, y) {
        this.paintVectors_3(graphics, x, y);
    }
}



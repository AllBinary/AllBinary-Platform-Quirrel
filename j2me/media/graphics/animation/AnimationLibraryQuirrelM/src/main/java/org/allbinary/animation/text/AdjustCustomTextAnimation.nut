/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.animation.text

::AdjustCustomTextAnimation <- class(::CustomTextAnimation) {
    static jclassname = "AdjustCustomTextAnimation";
    static jpackage = "org.allbinary.animation.text";
    static jinterfaces = " ";
    dx = 0;
    dy = 0;

    function initFields_AdjustCustomTextAnimation() {
        ;
        ;
    }
    

    function jinit_AdjustCustomTextAnimation_5(text, fontSize, dx, dy, animationBehavior) {
        ::CustomTextAnimation.jinit_CustomTextAnimation_3.call(this, text, fontSize, animationBehavior);
        this.initFields_AdjustCustomTextAnimation();
        this.dx = dx;
        this.dy = dy;
        return this;
    }
    

    function getDx_0() {
        return this.dx;
    }
    

    function setDx_1(dx) {
        this.dx = dx;
    }
    

    function getDy_0() {
        return this.dy;
    }
    

    function setDy_1(dy) {
        this.dy = dy;
    }
    

    function paintXY_3(graphics, x, y) {
        ::CustomTextAnimation.paintXY_3.call(this, graphics, ::jint(x + this.dx), ::jint(y + this.dy));
    }
}



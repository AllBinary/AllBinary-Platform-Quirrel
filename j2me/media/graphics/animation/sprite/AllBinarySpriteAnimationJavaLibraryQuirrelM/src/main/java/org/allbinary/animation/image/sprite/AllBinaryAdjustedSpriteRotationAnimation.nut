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
// package org.allbinary.animation.image.sprite

::AllBinaryAdjustedSpriteRotationAnimation <- class(::AllBinarySpriteRotationAnimation) {
    static jclassname = "AllBinaryAdjustedSpriteRotationAnimation";
    static jpackage = "org.allbinary.animation.image.sprite";
    static jinterfaces = " ";
    dx = 0;
    dy = 0;

    function initFields_AllBinaryAdjustedSpriteRotationAnimation() {
        ;
        ;
    }
    

    function jinit_AllBinaryAdjustedSpriteRotationAnimation_5(sprite, image, dx, dy, animationBehavior) {
        ::AllBinarySpriteRotationAnimation.jinit_AllBinarySpriteRotationAnimation_3.call(this, sprite, image, animationBehavior);
        this.initFields_AllBinaryAdjustedSpriteRotationAnimation();
        this.dx = dx;
        this.dy = dy;
        return this;
    }
    

    function paintXY_3(g, x, y) {
        this.sprite.setPosition_2(::jint(x + this.dx), ::jint(y + this.dy));
        this.paint_1(g);
    }
}



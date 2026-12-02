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

::AdjustedSpriteIndexedAnimation <- class(::SpriteIndexedAnimation) {
    static jclassname = "AdjustedSpriteIndexedAnimation";
    static jpackage = "org.allbinary.animation.image.sprite";
    static jinterfaces = " ";
    dx = 0;
    dy = 0;

    function initFields_AdjustedSpriteIndexedAnimation() {
        ;
        ;
    }
    

    function jinit_AdjustedSpriteIndexedAnimation_6(sprite, image, basicColorArray, dx, dy, animationBehavior) {
        ::SpriteIndexedAnimation.jinit_SpriteIndexedAnimation_4.call(this, sprite, image, basicColorArray, animationBehavior);
        this.initFields_AdjustedSpriteIndexedAnimation();
        this.dx = dx;
        this.dy = dy;
        return this;
    }
    

    function paintFrame_4(graphics, frame, x, y) {
        this.setFrame_1(frame);
        this.sprite.setPosition_2(::jint(x + this.dx), ::jint(y + this.dy));
        ::SpriteIndexedAnimation.paint_1.call(this, graphics);
    }
    

    function paintXY_3(g, x, y) {
        this.sprite.setPosition_2(::jint(x + this.dx), ::jint(y + this.dy));
        ::SpriteIndexedAnimation.paint_1.call(this, g);
    }
    

    function paint_1(g) {
        this.sprite.setPosition_2(this.dx, this.dy);
        ::SpriteIndexedAnimation.paint_1.call(this, g);
    }
}



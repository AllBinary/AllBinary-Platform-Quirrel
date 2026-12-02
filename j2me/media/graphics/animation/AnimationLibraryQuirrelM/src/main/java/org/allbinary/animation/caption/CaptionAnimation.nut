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
// package org.allbinary.animation.caption

::CaptionAnimation <- class(::Animation) {
    static jclassname = "CaptionAnimation";
    static jpackage = "org.allbinary.animation.caption";
    static jinterfaces = " ";
    animationInterface = null;
    overlayAnimationInterface = null;
    captionDx = 0;
    captionDy = 0;
    dx = 0;
    dy = 0;

    function initFields_CaptionAnimation() {
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_CaptionAnimation_6(animationInterface, overlayAnimationInterface, captionDx, captionDy, dx, dy) {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_CaptionAnimation();
        this.animationInterface = animationInterface;
        this.overlayAnimationInterface = overlayAnimationInterface;
        this.captionDx = captionDx;
        this.captionDy = captionDy;
        this.dx = dx;
        this.dy = dy;
        return this;
    }
    

    function nextFrame_0() {
    }
    

    function paintXY_3(graphics, x, y) {
        this.animationInterface.paintXY_3(graphics, ::jint(x + this.captionDx), ::jint(y + this.captionDy));
        this.overlayAnimationInterface.paintXY_3(graphics, ::jint(::jint(x + this.captionDx) + this.dx), ::jint(::jint(y + this.captionDy) + this.dy));
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
        this.animationInterface.paintThreedXYZ_4(graphics, ::jint(x + this.captionDx), ::jint(y + this.captionDy), z);
        this.overlayAnimationInterface.paintThreedXYZ_4(graphics, ::jint(::jint(x + this.captionDx) + this.dx), ::jint(::jint(y + this.captionDy) + this.dy), z);
    }
}



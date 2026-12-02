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

::CaptionIndexedAnimation <- class(::IndexedAnimation) {
    static jclassname = "CaptionIndexedAnimation";
    static jpackage = "org.allbinary.animation.caption";
    static jinterfaces = " ";
    animationInterface = null;
    movieIndexedAnimationInterface = null;
    captionDx = 0;
    captionDy = 0;
    dx = 0;
    dy = 0;
    time = 0;
    END_EVENT = null;
    timeDelayHelper = null;
    player = null;

    function initFields_CaptionIndexedAnimation() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_CaptionIndexedAnimation_9(animationInterface, movieIndexedAnimationInterface, player, captionDx, captionDy, dx, dy, time, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_CaptionIndexedAnimation();
        this.animationInterface = animationInterface;
        this.movieIndexedAnimationInterface = movieIndexedAnimationInterface;
        this.captionDx = captionDx;
        this.captionDy = captionDy;
        this.dx = dx;
        this.dy = dy;
        this.time = time;
        this.END_EVENT = ::AllBinaryEventObject().jinit_AllBinaryEventObject_1(this);
        local timePerFrame = ::jint(this.time / this.getSize_0());
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(timePerFrame);
        this.player = player;
        this.player.start_0();
        return this;
    }
    

    function nextFrame_0() {
        if (this.timeDelayHelper.isTime_1(::GameTickTimeDelayHelperFactory.getInstance_0().startTime)) {
            this.movieIndexedAnimationInterface.nextFrame_0();
        }
        if (this.isLastFrame_0()) {
            ::AnimationEventHandler.getInstance_0().fireEvent_1(this.END_EVENT);
        }
    }
    

    function isLastFrame_0() {
        if ((this.movieIndexedAnimationInterface.getFrame_0() == ::jint(this.getSize_0() - 1))) {
            return true;
        } else {
            return false;
        }
    }
    

    function previousFrame_0() {
        this.movieIndexedAnimationInterface.previousFrame_0();
    }
    

    function setFrame_1(index) {
        this.movieIndexedAnimationInterface.setFrame_1(index);
    }
    

    function getFrame_0() {
        return this.movieIndexedAnimationInterface.getFrame_0();
    }
    

    function getSize_0() {
        return this.movieIndexedAnimationInterface.getSize_0();
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function paintXY_3(graphics, x, y) {
        this.animationInterface.paintXY_3(graphics, ::jint(x + this.captionDx), ::jint(y + this.captionDy));
        this.movieIndexedAnimationInterface.paintXY_3(graphics, ::jint(::jint(x + this.captionDx) + this.dx), ::jint(::jint(y + this.captionDy) + this.dy));
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
        this.animationInterface.paintThreedXYZ_4(graphics, ::jint(x + this.captionDx), ::jint(y + this.captionDy), z);
        this.movieIndexedAnimationInterface.paintThreedXYZ_4(graphics, ::jint(::jint(x + this.captionDx) + this.dx), ::jint(::jint(y + this.captionDy) + this.dy), z);
    }
}



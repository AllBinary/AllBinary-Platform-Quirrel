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

::IndexedAnimation <- class(::Animation) {
    static jclassname = "IndexedAnimation";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " IndexedAnimationInterface ";
    logUtil = null;
    commonStrings = null;
    animationBehaviorP = null;

    function initFields_IndexedAnimation() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_IndexedAnimation_1(animationBehavior) {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_IndexedAnimation();
        this.animationBehaviorP = animationBehavior;
        return this;
    }
    

    function getAnimationBehavior_0() {
        return this.animationBehaviorP;
    }
    

    function reset_0() {
        this.animationBehaviorP.reset_0();
        this.setFrame_1(0);
    }
    

    function setFrame_1(index) {
    }
    

    function getFrame_0() {
        return 0;
    }
    

    function getAnimationSize_0() {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function getSize_0() {
        return 0;
    }
    

    function previousFrame_0() {
    }
    

    function isLastFrame_0() {
        if ((this.getFrame_0() == ::jint(this.getSize_0() - 1))) {
            return true;
        } else {
            return false;
        }
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function setState_1(indexedAnimation) {
        this.setFrame_1(indexedAnimation.getFrame_0());
        this.setDx_1(indexedAnimation.getDx_0());
        this.setDy_1(indexedAnimation.getDy_0());
    }
    

    function getWidth_0() {
        return 0;
    }
    

    function getHeight_0() {
        return 0;
    }
}



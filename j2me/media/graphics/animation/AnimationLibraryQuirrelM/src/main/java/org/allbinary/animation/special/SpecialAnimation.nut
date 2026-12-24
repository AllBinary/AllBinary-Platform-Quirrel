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
// package org.allbinary.animation.special

::SpecialAnimation <- class(::IndexedAnimation) {
    static jclassname = "SpecialAnimation";
    static jpackage = "org.allbinary.animation.special";
    static jinterfaces = " SpecialAnimationInterface ";
    static jclinitstate = [0, "SpecialAnimation"];

    function initFields_SpecialAnimation() {
    }
    function staticGet_NULL_SPECIAL_ANIMATION() {
        if (::SpecialAnimation.jclinitstate[0] != 3) {
            ::jclinit(::SpecialAnimation);
            if (!("SpecialAnimation.NULL_SPECIAL_ANIMATION" in ::jstatic)) {
                ::jstatic["SpecialAnimation.NULL_SPECIAL_ANIMATION"] <- null;
                ::jstatic["SpecialAnimation.NULL_SPECIAL_ANIMATION"] <- ::SpecialAnimation().jinit_SpecialAnimation_1(::IndexedAnimationBehavior().jinit_IndexedAnimationBehavior_2(1, 250));
            }
        }
        return ::jstatic["SpecialAnimation.NULL_SPECIAL_ANIMATION"];
    }
    function staticSet_NULL_SPECIAL_ANIMATION(value) {
        if (::SpecialAnimation.jclinitstate[0] != 3) ::jclinit(::SpecialAnimation);
        ::jstatic["SpecialAnimation.NULL_SPECIAL_ANIMATION"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SpecialAnimation, ["NULL_SPECIAL_ANIMATION"]);
    }
    

    function getInstance_0() {
        return ::SpecialAnimation.staticGet_NULL_SPECIAL_ANIMATION();
    }
    

    function jinit_SpecialAnimation_1(animationBehavior) {
        if (::SpecialAnimation.jclinitstate[0] != 3) ::jclinit(::SpecialAnimation);
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_SpecialAnimation();
        return this;
    }
    

    function nextFrame_0() {
        local indexedAnimationBehavior = (this.animationBehaviorP);
        indexedAnimationBehavior.loopIndex += (indexedAnimationBehavior.loopIndex != 2147483647 ? 1 : -4294967295);
    }
    

    function setLastFrame_0() {
    }
    

    function isComplete_0() {
        return false;
    }
    

    function open_0() {
    }
    

    function close_0() {
    }
    

    function process_0() {
    }
}



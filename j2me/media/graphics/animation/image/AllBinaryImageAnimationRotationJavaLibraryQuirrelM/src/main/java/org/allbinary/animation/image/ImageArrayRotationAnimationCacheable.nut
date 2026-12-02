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

::ImageArrayRotationAnimationCacheable <- class(::AdjustedImageArrayRotationAnimation) {
    static jclassname = "ImageArrayRotationAnimationCacheable";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " CacheableInterface ";

    function initFields_ImageArrayRotationAnimationCacheable() {
    }
    

    function jinit_ImageArrayRotationAnimationCacheable_2(anyType, animationBehavior) {
        ::AdjustedImageArrayRotationAnimation.jinit_AdjustedImageArrayRotationAnimation_6.call(this, (anyType).getImageArray_0(), (anyType).getAngleInfoP_0(), (anyType).getTotalAngle_0(), (anyType).getDx_0(), (anyType).getDy_0(), animationBehavior);
        this.initFields_ImageArrayRotationAnimationCacheable();
        return this;
    }
    

    function getKey_0() {
        return ::NullUtil.getInstance_0().NULL_OBJECT;
    }
    

    function toString_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
}



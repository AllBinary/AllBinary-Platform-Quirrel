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
// package org.allbinary.animation

::IndexedAnimationBehavior <- class(::AnimationBehavior) {
    static jclassname = "IndexedAnimationBehavior";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    frameDelayTime = 0;
    loopTotal = 0;
    elapsedTime = 0;
    loopIndex = 0;

    function initFields_IndexedAnimationBehavior() {
        ;
        ;
        this.elapsedTime = 0;
        this.loopIndex = 0;
    }
    

    function jinit_IndexedAnimationBehavior_2(loopTotal, frameDelayTime) {
        ::AnimationBehavior.jinit_AnimationBehavior_0.call(this);
        this.initFields_IndexedAnimationBehavior();
        this.loopTotal = loopTotal;
        this.frameDelayTime = frameDelayTime;
        return this;
    }
    

    function reset_0() {
        this.loopIndex = 0;
    }
}



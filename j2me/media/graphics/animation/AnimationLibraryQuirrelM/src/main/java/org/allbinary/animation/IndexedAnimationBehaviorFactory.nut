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

::IndexedAnimationBehaviorFactory <- class(::AnimationBehaviorFactory) {
    static jclassname = "IndexedAnimationBehaviorFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    frameDelayTime = 0;
    loopTotal = 0;

    function initFields_IndexedAnimationBehaviorFactory() {
        ;
        ;
    }
    

    function jinit_IndexedAnimationBehaviorFactory_2(loopTotal, frameDelayTime) {
        ::AnimationBehaviorFactory.jinit_AnimationBehaviorFactory_0.call(this);
        this.initFields_IndexedAnimationBehaviorFactory();
        this.loopTotal = loopTotal;
        this.frameDelayTime = frameDelayTime;
        return this;
    }
    

    function getOrCreateInstance_0() {
        return ::IndexedAnimationBehavior().jinit_IndexedAnimationBehavior_2(this.loopTotal, this.frameDelayTime);
    }
}



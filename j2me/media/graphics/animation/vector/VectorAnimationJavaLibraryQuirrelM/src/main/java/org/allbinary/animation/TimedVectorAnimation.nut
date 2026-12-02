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

::TimedVectorAnimation <- class(::VectorAnimation) {
    static jclassname = "TimedVectorAnimation";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    timeElapsedHelper = null;

    function initFields_TimedVectorAnimation() {
        this.timeElapsedHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(200);
    }
    

    function jinit_TimedVectorAnimation_3(currentPoints, basicColor, animationBehavior) {
        ::VectorAnimation.jinit_VectorAnimation_3.call(this, currentPoints, basicColor, animationBehavior);
        this.initFields_TimedVectorAnimation();
        return this;
    }
    

    function nextFrame_0() {
        if (this.timeElapsedHelper.isTime_1(::GameTickTimeDelayHelperFactory.getInstance_0().startTime)) {
            ::VectorAnimation.nextFrame_0.call(this);
        }
    }
}



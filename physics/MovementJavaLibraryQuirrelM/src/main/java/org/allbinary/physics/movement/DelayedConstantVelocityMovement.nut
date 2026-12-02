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
// package org.allbinary.physics.movement

::DelayedConstantVelocityMovement <- class(::BasicConstantVelocityMovement) {
    static jclassname = "DelayedConstantVelocityMovement";
    static jpackage = "org.allbinary.physics.movement";
    static jinterfaces = " ";
    timeDelayHelper = null;

    function initFields_DelayedConstantVelocityMovement() {
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(60);
    }
    

    function jinit_DelayedConstantVelocityMovement_2(basicDecimal, velocityProperties) {
        ::BasicConstantVelocityMovement.jinit_BasicConstantVelocityMovement_2.call(this, basicDecimal, velocityProperties);
        this.initFields_DelayedConstantVelocityMovement();
        return this;
    }
    

    function init_3(speedBasicDecimal, angle, otherAngle) {
    }
    

    function process_1(layer) {
        if (this.timeDelayHelper.isTime_1(::GameTickTimeDelayHelperFactory.getInstance_0().startTime)) {
            ::BasicConstantVelocityMovement.process_1.call(this, layer);
        }
    }
}



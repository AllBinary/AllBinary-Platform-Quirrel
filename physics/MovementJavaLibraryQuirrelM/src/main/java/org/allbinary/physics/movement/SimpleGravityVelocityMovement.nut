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

::SimpleGravityVelocityMovement <- class(::BasicConstantVelocityMovement) {
    static jclassname = "SimpleGravityVelocityMovement";
    static jpackage = "org.allbinary.physics.movement";
    static jinterfaces = " ";
    gravityUtil = null;

    function initFields_SimpleGravityVelocityMovement() {
        this.gravityUtil = ::GravityUtil.getInstance_0();
    }
    

    function jinit_SimpleGravityVelocityMovement_1(speedBasicDecimal) {
        ::BasicConstantVelocityMovement.jinit_BasicConstantVelocityMovement_2.call(this, speedBasicDecimal, ::VelocityProperties().jinit_VelocityProperties_2(::jint(speedBasicDecimal.getUnscaled_0()), ::jint(speedBasicDecimal.getUnscaled_0())));
        this.initFields_SimpleGravityVelocityMovement();
        return this;
    }
    

    function process_1(layer) {
        this.gravityUtil.process_2(this.getVelocityProperties_0(), this.gravityUtil.GAME_GRAVITY_VELOCITY);
        ::BasicConstantVelocityMovement.process_1.call(this, layer);
    }
}



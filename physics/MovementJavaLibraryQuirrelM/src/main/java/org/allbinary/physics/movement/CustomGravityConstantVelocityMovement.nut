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

::CustomGravityConstantVelocityMovement <- class(::BasicConstantVelocityMovement) {
    static jclassname = "CustomGravityConstantVelocityMovement";
    static jpackage = "org.allbinary.physics.movement";
    static jinterfaces = " ";
    customGravity = 0;
    gravityUtil = null;

    function initFields_CustomGravityConstantVelocityMovement() {
        ;
        this.gravityUtil = ::GravityUtil.getInstance_0();
    }
    

    function jinit_CustomGravityConstantVelocityMovement_2(speedBasicDecimal, customGravity) {
        ::BasicConstantVelocityMovement.jinit_BasicConstantVelocityMovement_2.call(this, speedBasicDecimal, ::VelocityProperties().jinit_VelocityProperties_2(::jint(speedBasicDecimal.getUnscaled_0()), ::jint(speedBasicDecimal.getUnscaled_0())));
        this.initFields_CustomGravityConstantVelocityMovement();
        this.customGravity = customGravity;
        return this;
    }
    

    function process_1(layer) {
        ::BasicConstantVelocityMovement.process_1.call(this, layer);
        this.gravityUtil.process_2(this.getVelocityProperties_0(), this.customGravity);
        local velocityProperties = this.getVelocityProperties_0();
        velocityProperties.limitMaxYForwardVelocity_0();
    }
}



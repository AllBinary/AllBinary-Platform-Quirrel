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

::NoBasicConstantVelocityMovement <- class(::BasicConstantVelocityMovement) {
    static jclassname = "NoBasicConstantVelocityMovement";
    static jpackage = "org.allbinary.physics.movement";
    static jinterfaces = " ";

    function initFields_NoBasicConstantVelocityMovement() {
    }
    

    function jinit_NoBasicConstantVelocityMovement_0() {
        ::BasicConstantVelocityMovement.jinit_BasicConstantVelocityMovement_2.call(this, ::BasicDecimal.staticGet_ZERO_BIGDECIMAL(), ::BasicVelocityProperties().jinit_BasicVelocityProperties_0());
        this.initFields_NoBasicConstantVelocityMovement();
        return this;
    }
    

    function process_1(layer) {
    }
}



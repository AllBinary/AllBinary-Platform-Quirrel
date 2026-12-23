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

::XYOscillateVelocityMovement <- class(::BasicConstantVelocityMovement) {
    static jclassname = "XYOscillateVelocityMovement";
    static jpackage = "org.allbinary.physics.movement";
    static jinterfaces = " ";
    oscillateMin = 0;
    oscillateMax = 0;
    oscillate = 0;
    oscillatePositive = false;

    function initFields_XYOscillateVelocityMovement() {
        ;
        ;
        ;
        ;
    }
    

    function jinit_XYOscillateVelocityMovement_3(speedBasicDecimal, oscillateMin, oscillateMax) {
        ::BasicConstantVelocityMovement.jinit_BasicConstantVelocityMovement_2.call(this, speedBasicDecimal, ::VelocityProperties().jinit_VelocityProperties_2(::jint(speedBasicDecimal.getUnscaled_0()), ::jint(speedBasicDecimal.getUnscaled_0())));
        this.initFields_XYOscillateVelocityMovement();
        this.oscillateMin = oscillateMin;
        this.oscillateMax = oscillateMax;
        return this;
    }
    

    function process_1(layer) {
        ::BasicConstantVelocityMovement.process_1.call(this, layer);
        if ((this.oscillate < this.oscillateMin)) {
            this.oscillatePositive = true;
            this.getVelocityProperties_0().getVelocityYBasicDecimalP_0().addint_1(3000);
        } else if ((this.oscillate > this.oscillateMax)) {
            this.oscillatePositive = false;
            this.getVelocityProperties_0().getVelocityYBasicDecimalP_0().subtractint_1(3000);
        }
        if (this.oscillatePositive) {
            this.oscillate += (this.oscillate != 2147483647 ? 1 : -4294967295);
            this.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addint_1(5000);
        } else {
            this.oscillate -= (this.oscillate != -2147483648 ? 1 : -4294967295);
            this.getVelocityProperties_0().getVelocityXBasicDecimalP_0().subtractint_1(5000);
        }
    }
}



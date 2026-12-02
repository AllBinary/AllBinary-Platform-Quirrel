// Generated Code Do Not Modify
// package org.allbinary.physics.movement

::PreciseConstantVelocityMovement <- class(::BasicConstantVelocityMovement) {
    static jclassname = "PreciseConstantVelocityMovement";
    static jpackage = "org.allbinary.physics.movement";
    static jinterfaces = " ";
    accumulatedX = 0;
    accumulatedY = 0;
    accumulatedZ = 0;
    factorValue = 0;

    function initFields_PreciseConstantVelocityMovement() {
        this.accumulatedX = 0;
        this.accumulatedY = 0;
        this.accumulatedZ = 0;
        this.factorValue = ::ScaleFactorFactory.getInstance_0().DEFAULT_SCALE_VALUE;
    }
    

    function jinit_PreciseConstantVelocityMovement_2(basicDecimal, velocityProperties) {
        ::BasicConstantVelocityMovement.jinit_BasicConstantVelocityMovement_2.call(this, basicDecimal, velocityProperties);
        this.initFields_PreciseConstantVelocityMovement();
        return this;
    }
    

    function init_3(speedBasicDecimal, angle, otherAngle) {
    }
    

    function process_1(layer) {
        local mathUtil = ::MathUtil.getInstance_0();
        local velocityProperties = this.getVelocityProperties_0();
        this.accumulatedX = ::jint(((this.accumulatedX + velocityProperties.getVelocityXBasicDecimalP_0().getUnscaled_0())));
        this.accumulatedY = ::jint(((this.accumulatedY + velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0())));
        this.accumulatedZ = ::jint(((this.accumulatedZ + velocityProperties.getVelocityZBasicDecimalP_0().getUnscaled_0())));
        layer.moveDXYZ_3(::jint(this.accumulatedX / this.factorValue), ::jint(this.accumulatedY / this.factorValue), ::jint(this.accumulatedZ / this.factorValue));
        if ((mathUtil.abs_1(this.accumulatedX) > this.factorValue)) {
            this.accumulatedX = 0;
        }
        if ((mathUtil.abs_1(this.accumulatedY) > this.factorValue)) {
            this.accumulatedY = 0;
        }
        if ((mathUtil.abs_1(this.accumulatedZ) > this.factorValue)) {
            this.accumulatedZ = 0;
        }
    }
}



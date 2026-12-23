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

::BasicConstantVelocityMovement <- class(::Movement) {
    static jclassname = "BasicConstantVelocityMovement";
    static jpackage = "org.allbinary.physics.movement";
    static jinterfaces = " VelocityInterfaceCompositeInterface ";
    velocityProperties = null;
    speedBasicDecimal = null;
    axisMathVectorUtil = null;

    function initFields_BasicConstantVelocityMovement() {
        ;
        this.speedBasicDecimal = ::BasicDecimal.staticGet_ZERO_BIGDECIMAL();
        this.axisMathVectorUtil = ::AxisMathVectorUtil.getInstance_0();
    }
    

    function jinit_BasicConstantVelocityMovement_2(basicDecimal, velocityProperties) {
        ::Movement.jinit_Movement_0.call(this);
        this.initFields_BasicConstantVelocityMovement();
        this.setSpeedBasicDecimal_1(basicDecimal);
        this.velocityProperties = velocityProperties;
        return this;
    }
    

    function init_3(speedBasicDecimal, angle, otherAngle) {
        this.speedBasicDecimal = speedBasicDecimal;
        local angleFactory = ::AngleFactory.getInstance_0();
        this.velocityProperties.setVelocityWithBigDecimal_3(speedBasicDecimal, angleFactory.getAt_1(angle), angleFactory.getAt_1(otherAngle));
    }
    

    function moveOutsideRadius_4(layer, radius, angle, otherAngle) {
        local scaleFactorValue = this.speedBasicDecimal.getScaledFactorValue_0();
        local xVector = ::jint((::jldiv(this.axisMathVectorUtil.calculateX_2(radius, angle), scaleFactorValue)));
        local yVector = ::jint((::jldiv(this.axisMathVectorUtil.calculateY_2(radius, angle), scaleFactorValue)));
        local zVector = ::jint((::jldiv(this.axisMathVectorUtil.calculateZ_2(radius, otherAngle), scaleFactorValue)));
        layer.moveDXYZ_3(xVector, yVector, zVector);
    }
    

    function process_1(layer) {
        layer.moveDXYZ_3(this.velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0(), this.velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0(), this.velocityProperties.getVelocityZBasicDecimalP_0().getScaled_0());
    }
    

    function toString_0() {
        return ::jcall(this.velocityProperties, "toString_0");
    }
    

    function stop_0() {
        this.velocityProperties.zero_0();
    }
    

    function getVelocityProperties_0() {
        return this.velocityProperties;
    }
    

    function setVelocityProperties_1(velocityProperties) {
        this.velocityProperties = velocityProperties;
    }
    

    function setSpeedBasicDecimal_1(speedBasicDecimal) {
        this.speedBasicDecimal = speedBasicDecimal;
    }
    

    function getSpeedBasicDecimal_0() {
        return this.speedBasicDecimal;
    }
}



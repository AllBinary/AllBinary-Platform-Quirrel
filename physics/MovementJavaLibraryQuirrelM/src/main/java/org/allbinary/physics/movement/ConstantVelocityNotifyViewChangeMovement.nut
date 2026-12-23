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

::ConstantVelocityNotifyViewChangeMovement <- class(::Movement) {
    static jclassname = "ConstantVelocityNotifyViewChangeMovement";
    static jpackage = "org.allbinary.physics.movement";
    static jinterfaces = " ";
    basicVelocityProperties = null;
    speedBasicDecimal = null;
    axisMathVectorUtil = null;

    function initFields_ConstantVelocityNotifyViewChangeMovement() {
        ;
        ;
        this.axisMathVectorUtil = ::AxisMathVectorUtil.getInstance_0();
    }
    

    function jinit_ConstantVelocityNotifyViewChangeMovement_0() {
        ::Movement.jinit_Movement_0.call(this);
        this.initFields_ConstantVelocityNotifyViewChangeMovement();
        this.speedBasicDecimal = ::BasicDecimal.staticGet_ZERO_BIGDECIMAL();
        this.basicVelocityProperties = ::BasicVelocityProperties().jinit_BasicVelocityProperties_0();
        return this;
    }
    

    function init_3(speedBasicDecimal, angle, otherAngle) {
        this.speedBasicDecimal = speedBasicDecimal;
        local angleFactory = ::AngleFactory.getInstance_0();
        this.basicVelocityProperties.setVelocityWithBigDecimal_3(speedBasicDecimal, angleFactory.getAt_1(angle), angleFactory.getAt_1(otherAngle));
    }
    

    function moveOutsideRadius_4(layer, radius, angle, otherAngle) {
        local scaleFactorValue = this.speedBasicDecimal.getScaledFactorValue_0();
        local xVector = ::jint((::jldiv(this.axisMathVectorUtil.calculateX_2(radius, angle), scaleFactorValue)));
        local yVector = ::jint((::jldiv(this.axisMathVectorUtil.calculateY_2(radius, angle), scaleFactorValue)));
        local zVector = ::jint((::jldiv(this.axisMathVectorUtil.calculateZ_2(radius, otherAngle), scaleFactorValue)));
        layer.moveDXYZ_3(xVector, yVector, zVector);
    }
    

    function process_1(layer) {
        local x = this.basicVelocityProperties.getVelocityXBasicDecimalP_0().getScaled_0();
        local y = this.basicVelocityProperties.getVelocityYBasicDecimalP_0().getScaled_0();
        local z = this.basicVelocityProperties.getVelocityZBasicDecimalP_0().getScaled_0();
        layer.moveDXYZ_3(x, y, z);
        if ((((x != 0) || (y != 0)) || (z != 0))) {
            layer.onViewPositionChangeEvent_0();
        }
    }
    

    function stop_0() {
        this.basicVelocityProperties.zero_0();
    }
}



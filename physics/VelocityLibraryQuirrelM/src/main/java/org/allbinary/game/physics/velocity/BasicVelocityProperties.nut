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
// package org.allbinary.game.physics.velocity

::BasicVelocityProperties <- class(::JObject) {
    static jclassname = "BasicVelocityProperties";
    static jpackage = "org.allbinary.game.physics.velocity";
    static jinterfaces = " BasicVelocityInterface ";
    logUtil = null;
    velocityXBasicDecimal = null;
    velocityYBasicDecimal = null;
    velocityZBasicDecimal = null;
    axisMathVectorUtil = null;
    directionUtil = null;

    function initFields_BasicVelocityProperties() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        this.axisMathVectorUtil = ::AxisMathVectorUtil.getInstance_0();
        this.directionUtil = ::DirectionUtil.getInstance_0();
    }
    

    function jinit_BasicVelocityProperties_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicVelocityProperties();
        this.velocityXBasicDecimal = ::BasicDecimal().jinit_BasicDecimal_1(0);
        this.velocityYBasicDecimal = ::BasicDecimal().jinit_BasicDecimal_1(0);
        this.velocityZBasicDecimal = ::BasicDecimal().jinit_BasicDecimal_1(0);
        return this;
    }
    

    function zero_0() {
        this.velocityXBasicDecimal.setint_1(0);
        this.velocityYBasicDecimal.setint_1(0);
        this.velocityZBasicDecimal.setint_1(0);
    }
    

    function getVelocityXBasicDecimalP_0() {
        return this.velocityXBasicDecimal;
    }
    

    function getVelocityYBasicDecimalP_0() {
        return this.velocityYBasicDecimal;
    }
    

    function getVelocityZBasicDecimalP_0() {
        return this.velocityZBasicDecimal;
    }
    

    function setVelocityWithBigDecimalAndDirection_3(magnitudeBasicDecimal, direction, otherDirection) {
        local angle = this.directionUtil.getAngle_1(direction);
        local otherAngle = this.directionUtil.getAngle_1(otherDirection);
        this.setVelocityWithBigDecimal_3(magnitudeBasicDecimal, angle, otherAngle);
    }
    

    function setVelocityWithDirection_3(magnitude, direction, otherDirection) {
        local angle = this.directionUtil.getAngle_1(direction);
        local otherAngle = this.directionUtil.getAngle_1(otherDirection);
        this.setVelocity_3(magnitude, angle, otherAngle);
    }
    

    function addVelocityWithBigDecimalAndDirection_3(magnitudeBasicDecimal, direction, otherDirection) {
        local angle = this.directionUtil.getAngle_1(direction);
        local otherAngle = this.directionUtil.getAngle_1(otherDirection);
        this.addVelocityWithBigDecimal_3(magnitudeBasicDecimal, angle, otherAngle);
    }
    

    function addVelocityWithDirection_3(magnitude, direction, otherDirection) {
        local angle = this.directionUtil.getAngle_1(direction);
        local otherAngle = this.directionUtil.getAngle_1(otherDirection);
        this.addVelocity_3(magnitude, angle, otherAngle);
    }
    

    function setVelocityWithBigDecimal_3(magnitudeBasicDecimal, angle, otherAngle) {
        local magnitude = magnitudeBasicDecimal.getUnscaled_0();
        this.setVelocity_3(magnitude, angle, otherAngle);
    }
    

    function addVelocityWithBigDecimal_3(magnitudeBasicDecimal, angle, otherAngle) {
        local magnitude = magnitudeBasicDecimal.getUnscaled_0();
        this.addVelocity_3(magnitude, angle, otherAngle);
    }
    

    function setVelocity_3(magnitude, angle, otherAngle) {
        this.setVelocityi_3(magnitude, ::jint(angle.getValue_0()), ::jint(otherAngle.getValue_0()));
    }
    

    function addVelocity_3(magnitude, angle, otherAngle) {
        this.addVelocityi_3(magnitude, ::jint(angle.getValue_0()), ::jint(otherAngle.getValue_0()));
    }
    

    function setVelocityi_3(magnitude, angle, otherAngle) {
        local xVector = (::jldiv(this.axisMathVectorUtil.calculateX_2(magnitude, angle), this.velocityXBasicDecimal.getScaledFactorValue_0()));
        local yVector = (::jldiv(this.axisMathVectorUtil.calculateY_2(magnitude, angle), this.velocityYBasicDecimal.getScaledFactorValue_0()));
        local zVector = (::jldiv(this.axisMathVectorUtil.calculateZ_2(magnitude, otherAngle), this.velocityZBasicDecimal.getScaledFactorValue_0()));
        this.velocityXBasicDecimal.setlong_1(xVector);
        this.velocityYBasicDecimal.setlong_1(yVector);
        this.velocityZBasicDecimal.setlong_1(zVector);
    }
    

    function addVelocityi_3(magnitude, angle, otherAngle) {
        local xVector = (::jldiv(this.axisMathVectorUtil.calculateX_2(magnitude, angle), this.velocityXBasicDecimal.getScaledFactorValue_0()));
        local yVector = (::jldiv(this.axisMathVectorUtil.calculateY_2(magnitude, angle), this.velocityYBasicDecimal.getScaledFactorValue_0()));
        local zVector = (::jldiv(this.axisMathVectorUtil.calculateZ_2(magnitude, otherAngle), this.velocityZBasicDecimal.getScaledFactorValue_0()));
        this.velocityXBasicDecimal.addlong_1(xVector);
        this.velocityYBasicDecimal.addlong_1(yVector);
        this.velocityZBasicDecimal.addlong_1(zVector);
    }
    

    function toString_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        local positionStrings = ::PositionStrings.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local stringUtil = ::StringUtil.getInstance_0();
        stringBuffer.append_1("Velocity ");
        stringBuffer.append_1(positionStrings.X_LABEL);
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", this.velocityXBasicDecimal));
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(positionStrings.Y_LABEL);
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", this.velocityYBasicDecimal));
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(positionStrings.Z_LABEL);
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", this.velocityZBasicDecimal));
        return ::jcall(stringBuffer, "toString_0");
    }
}



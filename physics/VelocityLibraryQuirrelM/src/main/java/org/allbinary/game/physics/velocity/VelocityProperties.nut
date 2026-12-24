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

::VelocityProperties <- class(::BasicVelocityProperties) {
    static jclassname = "VelocityProperties";
    static jpackage = "org.allbinary.game.physics.velocity";
    static jinterfaces = " VelocityInterface ";
    static jclinitstate = [0, "VelocityProperties"];
    maxForwardVelocity = 0;
    maxReverseVelocity = 0;

    function initFields_VelocityProperties() {
        ;
        ;
    }
    function staticGet_NULL_VELOCITY_PROPERTIES() {
        if (::VelocityProperties.jclinitstate[0] != 3) {
            ::jclinit(::VelocityProperties);
            if (!("VelocityProperties.NULL_VELOCITY_PROPERTIES" in ::jstatic)) {
                ::jstatic["VelocityProperties.NULL_VELOCITY_PROPERTIES"] <- null;
                ::jstatic["VelocityProperties.NULL_VELOCITY_PROPERTIES"] <- ::VelocityProperties().jinit_VelocityProperties_2(0, 0);
            }
        }
        return ::jstatic["VelocityProperties.NULL_VELOCITY_PROPERTIES"];
    }
    function staticSet_NULL_VELOCITY_PROPERTIES(value) {
        if (::VelocityProperties.jclinitstate[0] != 3) ::jclinit(::VelocityProperties);
        ::jstatic["VelocityProperties.NULL_VELOCITY_PROPERTIES"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::VelocityProperties, ["NULL_VELOCITY_PROPERTIES"]);
    }
    

    function jinit_VelocityProperties_2(maxForwardVelocity, maxReverseVelocity) {
        if (::VelocityProperties.jclinitstate[0] != 3) ::jclinit(::VelocityProperties);
        ::BasicVelocityProperties.jinit_BasicVelocityProperties_0.call(this);
        this.initFields_VelocityProperties();
        this.setMaxForwardVelocity_1(maxForwardVelocity);
        this.setMaxReverseVelocity_1(maxReverseVelocity);
        return this;
    }
    

    function getMaxForwardVelocity_0() {
        return this.maxForwardVelocity;
    }
    

    function setMaxForwardVelocity_1(maxForwardVelocity) {
        this.maxForwardVelocity = maxForwardVelocity;
    }
    

    function getMaxReverseVelocity_0() {
        return this.maxReverseVelocity;
    }
    

    function setMaxReverseVelocity_1(maxReverseVelocity) {
        this.maxReverseVelocity = maxReverseVelocity;
    }
    

    function limitMaxXYForwardVelocity_0() {
        this.limitMaxXYVelocity_1(this.getMaxForwardVelocity_0());
    }
    

    function limitMaxXYReverseVelocity_0() {
        this.limitMaxXYVelocity_1(this.getMaxReverseVelocity_0());
    }
    

    function limitMaxYForwardVelocity_0() {
        this.limitMaxYVelocity_1(this.getMaxForwardVelocity_0());
    }
    

    function limitMaxYReverseVelocity_0() {
        this.limitMaxYVelocity_1(this.getMaxReverseVelocity_0());
    }
    

    function limitMaxXForwardVelocity_0() {
        this.limitMaxXVelocity_1(this.getMaxForwardVelocity_0());
    }
    

    function limitMaxXReverseVelocity_0() {
        this.limitMaxXVelocity_1(this.getMaxReverseVelocity_0());
    }
    

    function isOverXYMaxForwardVelocity_0() {
        return this.isOverXYMaxVelocity_1(this.getMaxForwardVelocity_0());
    }
    

    function isOverXYMaxReverseVelocity_0() {
        return this.isOverXYMaxVelocity_1(this.getMaxReverseVelocity_0());
    }
    

    function limitXYToForwardAndReverseMaxVelocity_0() {
        this.limitMaxXYForwardVelocity_0();
        this.limitMaxXYReverseVelocity_0();
    }
    

    function limitMaxXYVelocity_1(maxVelocity) {
        this.limitMaxXVelocity_1(maxVelocity);
        this.limitMaxYVelocity_1(maxVelocity);
    }
    

    function limitMaxPositiveYVelocity_1(maxVelocity) {
        if ((this.velocityYBasicDecimal.getUnscaled_0() > maxVelocity)) {
            this.velocityYBasicDecimal.setint_1(maxVelocity);
        }
    }
    

    function limitMaxNegativeYVelocity_1(maxVelocity) {
        if ((this.velocityYBasicDecimal.getUnscaled_0() < ::jint(-maxVelocity))) {
            this.velocityYBasicDecimal.setint_1(::jint(-maxVelocity));
        }
    }
    

    function limitMaxYVelocity_1(maxVelocity) {
        this.limitMaxPositiveYVelocity_1(maxVelocity);
        this.limitMaxNegativeYVelocity_1(maxVelocity);
    }
    

    function limitMaxXVelocity_1(maxVelocity) {
        if ((this.velocityXBasicDecimal.getUnscaled_0() > maxVelocity)) {
            this.velocityXBasicDecimal.setint_1(maxVelocity);
        }
        if ((this.velocityXBasicDecimal.getUnscaled_0() < ::jint(-maxVelocity))) {
            this.velocityXBasicDecimal.setint_1(::jint(-maxVelocity));
        }
    }
    

    function isOverXYMaxVelocity_1(maxVelocity) {
        if ((this.velocityXBasicDecimal.getUnscaled_0() > maxVelocity)) {
            return true;
        }
        if ((this.velocityXBasicDecimal.getUnscaled_0() < ::jint(-maxVelocity))) {
            return true;
        }
        if ((this.velocityYBasicDecimal.getUnscaled_0() > maxVelocity)) {
            return true;
        }
        if ((this.velocityYBasicDecimal.getUnscaled_0() < ::jint(-maxVelocity))) {
            return true;
        }
        return false;
    }
    

    function setVelocityi_3(magnitude, angle, otherAngle) {
        ::BasicVelocityProperties.setVelocityi_3.call(this, magnitude, angle, otherAngle);
        this.limitXYToForwardAndReverseMaxVelocity_0();
    }
    

    function addVelocityi_3(magnitude, angle, otherAngle) {
        ::BasicVelocityProperties.addVelocityi_3.call(this, magnitude, angle, otherAngle);
        this.limitXYToForwardAndReverseMaxVelocity_0();
    }
}



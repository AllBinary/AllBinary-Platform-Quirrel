/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

::TopViewGameLayerBehavior <- class(::GameLayerBehavior) {
    static jclassname = "TopViewGameLayerBehavior";
    static jpackage = "org.allbinary.game.behavior.topview";
    static jinterfaces = " ";
    maxGravityActionIndex = 0;
    isJumpAction = false;
    isJumpOver = false;
    isFallingWithoutJumpAttempt = false;
    gravityActionIndex = 0;

    function initFields_TopViewGameLayerBehavior() {
        ;
        this.isJumpAction = true;
        this.isJumpOver = false;
        this.isFallingWithoutJumpAttempt = false;
        this.gravityActionIndex = 0;
    }
    

    function jinit_TopViewGameLayerBehavior_1(maxGravityActionIndex) {
        ::GameLayerBehavior.jinit_GameLayerBehavior_0.call(this);
        this.initFields_TopViewGameLayerBehavior();
        this.maxGravityActionIndex = maxGravityActionIndex;
        return this;
    }
    

    function gravity_0() {
        if ((this.gravityActionIndex == 0)) {
            this.gravityActionIndex += (this.gravityActionIndex != 2147483647 ? 1 : -4294967295);
            this.isFallingWithoutJumpAttempt = true;
        }
    }
    

    function land_1(velocityProperties) {
        velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0);
        this.landReset_0();
    }
    

    function landReset_0() {
        this.gravityActionIndex = 0;
        this.isFallingWithoutJumpAttempt = false;
        this.isJumpAction = true;
        this.isJumpOver = false;
    }
    

    function up_4(velocityProperties, acceleration, jumpBehavior, accelerationMultiplier) {
        if (!this.isJumpOver) {
            if ((this.gravityActionIndex < this.maxGravityActionIndex)) {
                local acceleration2 = ::jint(::jint(-acceleration.getForward_0()) * accelerationMultiplier);
                velocityProperties.getVelocityYBasicDecimalP_0().addint_1(acceleration2);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity_0();
                this.gravityActionIndex += (this.gravityActionIndex != 2147483647 ? 1 : -4294967295);
            } else {
            }
        } else {
        }
        if (this.isJumpAction) {
            jumpBehavior.process_0();
            this.isJumpAction = false;
        }
    }
    

    function inputFrames_1(velocityProperties) {
        if (((this.gravityActionIndex > 0) && (velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() > 0))) {
            this.isJumpOver = true;
        }
    }
}



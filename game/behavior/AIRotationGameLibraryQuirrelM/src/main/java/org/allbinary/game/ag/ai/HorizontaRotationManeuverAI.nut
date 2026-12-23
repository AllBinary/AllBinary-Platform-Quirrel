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
// package org.allbinary.game.ag.ai

::HorizontaRotationManeuverAI <- class(::BasicAI) {
    static jclassname = "HorizontaRotationManeuverAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ArtificialIntelligenceTransitionInterface ";
    circularIndexUtil = null;
    currentSpeedDivisor = 0;
    rotationAnimationInterface = null;
    baseVelocityInterface = null;
    velocityInterface = null;

    function initFields_HorizontaRotationManeuverAI() {
        this.circularIndexUtil = ::CircularIndexUtil.createInstanceAt_2(10, ::Integer.staticGet_MAX_VALUE());
        this.currentSpeedDivisor = 5;
        ;
        ;
        ;
    }
    

    function jinit_HorizontaRotationManeuverAI_2(ownerLayerInterface, gameInput) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_HorizontaRotationManeuverAI();
        local rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface_0();
        this.rotationAnimationInterface = rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface_0();
        local velocityInterfaceCompositeInterface = this.getOwnerLayerInterface_0();
        this.baseVelocityInterface = velocityInterfaceCompositeInterface.getVelocityProperties_0();
        this.velocityInterface = this.baseVelocityInterface;
        local rotationAnimationInterface = this.rotationAnimationInterface;
        local angleIncrementInfo = rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0();
        rotationAnimationInterfaceCompositeInterface.setFrame_1(::jcall(angleIncrementInfo.RIGHT_FRAME, "intValue_0"));
        return this;
    }
    

    function transition_0() {
        local rotationAnimationInterface = this.rotationAnimationInterface;
        local angleIncrementInfo = rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0();
        local rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface_0();
        rotationAnimationInterfaceCompositeInterface.setFrame_1(::jcall(angleIncrementInfo.RIGHT_FRAME, "intValue_0"));
        local allbinaryLayer = this.getOwnerLayerInterface_0();
        allbinaryLayer.setPosition_3(allbinaryLayer.getXP_0(), 1, allbinaryLayer.getZP_0());
    }
    

    function processAI_1(allBinaryLayerManager) {
        local rotationAnimationInterface = (this.rotationAnimationInterface);
        local angleIncrementInfo = rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0();
        local frame = this.rotationAnimationInterface.getFrame_0();
        local ownerLayerInterface = this.getOwnerLayerInterface_0();
        if (((::jint(ownerLayerInterface.getXP_0() - ownerLayerInterface.getWidth_0()) <= 0) && (frame == ::jcall(angleIncrementInfo.LEFT_FRAME, "intValue_0")))) {
            this.reverse_0();
            this.drop_0();
        }
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        if (((::jint(ownerLayerInterface.getX2_0() + ownerLayerInterface.getWidth_0()) > displayInfo.getLastWidth_0()) && (frame == ::jcall(angleIncrementInfo.RIGHT_FRAME, "intValue_0")))) {
            this.reverse_0();
            this.accelerate_0();
            this.drop_0();
        }
        local index = this.circularIndexUtil.getIndex_0();
        if ((((index % this.currentSpeedDivisor) == 0) && ((index % 2) == 0))) {
            ::BasicAI.processKeyAI_1.call(this, ::Canvas.staticGet_UP());
            this.velocityInterface.limitMaxXYVelocity_1(::jint(this.velocityInterface.getMaxForwardVelocity_0() / this.currentSpeedDivisor));
        }
        this.circularIndexUtil.next_0();
        if ((frame == ::jcall(angleIncrementInfo.LEFT_FRAME, "intValue_0"))) {
            ::BasicAI.processKeyAI_1.call(this, ::Canvas.staticGet_KEY_NUM0());
        } else if ((frame == ::jcall(angleIncrementInfo.RIGHT_FRAME, "intValue_0"))) {
            ::BasicAI.processKeyAI_1.call(this, ::Canvas.staticGet_KEY_POUND());
        }
    }
    

    function reverse_0() {
        local rotationAnimationInterface = this.rotationAnimationInterface;
        local angleIncrementInfo = rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0();
        local frame = this.rotationAnimationInterface.getFrame_0();
        if ((frame == ::jcall(angleIncrementInfo.LEFT_FRAME, "intValue_0"))) {
            local rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface_0();
            rotationAnimationInterfaceCompositeInterface.setFrame_1(::jcall(angleIncrementInfo.RIGHT_FRAME, "intValue_0"));
            this.baseVelocityInterface.zero_0();
        } else if ((frame == ::jcall(angleIncrementInfo.RIGHT_FRAME, "intValue_0"))) {
            local rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface_0();
            rotationAnimationInterfaceCompositeInterface.setFrame_1(::jcall(angleIncrementInfo.LEFT_FRAME, "intValue_0"));
            this.baseVelocityInterface.zero_0();
        }
    }
    

    function accelerate_0() {
        if ((this.currentSpeedDivisor > 1)) {
            this.currentSpeedDivisor -= (this.currentSpeedDivisor != -2147483648 ? 1 : -4294967295);
        }
    }
    

    function drop_0() {
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        local ownerLayerInterface = this.getOwnerLayerInterface_0();
        local y = ownerLayerInterface.getYP_0();
        if ((::jint(ownerLayerInterface.getY2_0() + ownerLayerInterface.getHeight_0()) > displayInfo.getLastHeight_0())) {
            y = 0;
        } else {
            y = ::jint(y + ::jint(ownerLayerInterface.getHeight_0() + 1));
        }
        ownerLayerInterface.setPosition_3(ownerLayerInterface.getXP_0(), y, ownerLayerInterface.getZP_0());
    }
    

    function getId_0() {
        return ::ArtificialIntelligence.staticGet_AI_ID();
    }
}



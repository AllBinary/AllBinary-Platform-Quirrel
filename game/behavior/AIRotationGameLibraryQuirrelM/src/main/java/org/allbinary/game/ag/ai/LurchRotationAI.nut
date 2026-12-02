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

::LurchRotationAI <- class(::LurchAI) {
    static jclassname = "LurchRotationAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    rotationAnimationInterface = null;

    function initFields_LurchRotationAI() {
        ;
    }
    

    function jinit_LurchRotationAI_2(ownerLayerInterface, gameInput) {
        ::LurchAI.jinit_LurchAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_LurchRotationAI();
        local rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface_0();
        this.rotationAnimationInterface = rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface_0();
        this.update_0();
        return this;
    }
    

    function reverse_0() {
        ::LurchAI.reverse_0.call(this);
        this.update_0();
    }
    

    function update_0() {
        if ((this.currentRelativeAngle == 0)) {
            local rotationAnimationInterface = this.rotationAnimationInterface;
            local angleIncrementInfo = rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0();
            local rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface_0();
            rotationAnimationInterfaceCompositeInterface.setFrame_1(::jcall(angleIncrementInfo.RIGHT_FRAME, "intValue_0"));
        } else if ((this.currentRelativeAngle == 180)) {
            local rotationAnimationInterface = this.rotationAnimationInterface;
            local angleIncrementInfo = rotationAnimationInterface.getAngleInfoP_0().getAngleIncrementInfo_0();
            local rotationAnimationInterfaceCompositeInterface = this.getOwnerLayerInterface_0();
            rotationAnimationInterfaceCompositeInterface.setFrame_1(::jcall(angleIncrementInfo.LEFT_FRAME, "intValue_0"));
        }
    }
}



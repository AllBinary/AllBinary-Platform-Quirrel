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

::StopAtEdgeAI <- class(::BasicAI) {
    static jclassname = "StopAtEdgeAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";

    function initFields_StopAtEdgeAI() {
    }
    

    function jinit_StopAtEdgeAI_2(ownerLayerInterface, gameInput) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_StopAtEdgeAI();
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        local ownerLayerInterface = this.getOwnerLayerInterface_0();
        local velocityInterfaceCompositeInterface = (ownerLayerInterface);
        local velocityProperties = velocityInterfaceCompositeInterface.getVelocityProperties_0();
        local x = ownerLayerInterface.getXP_0();
        local y = ownerLayerInterface.getYP_0();
        local x2 = ownerLayerInterface.getX2_0();
        local y2 = ownerLayerInterface.getY2_0();
        local width = ownerLayerInterface.getWidth_0();
        local height = ownerLayerInterface.getHeight_0();
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        if ((::jint(x2 + velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0()) > displayInfo.getLastWidth_0())) {
            ownerLayerInterface.setPosition_3(::jint(displayInfo.getLastWidth_0() - width), y, ownerLayerInterface.getZP_0());
            velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0);
        }
        if ((::jint(y2 + velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0()) > displayInfo.getLastHeight_0())) {
            ownerLayerInterface.setPosition_3(x, ::jint(displayInfo.getLastHeight_0() - height), ownerLayerInterface.getZP_0());
            velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
        }
        if ((::jint(x + velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0()) < 0)) {
            ownerLayerInterface.setPosition_3(0, y, ownerLayerInterface.getZP_0());
            velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0);
        }
        if ((::jint(y + velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0()) < 0)) {
            ownerLayerInterface.setPosition_3(x, 0, ownerLayerInterface.getZP_0());
            velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
        }
    }
}



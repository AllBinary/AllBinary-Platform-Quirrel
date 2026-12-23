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

::UpDownVectorAI <- class(::BasicAI) {
    static jclassname = "UpDownVectorAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    velocityInterface = null;
    index = 0;

    function initFields_UpDownVectorAI() {
        ;
        this.index = 0;
    }
    

    function jinit_UpDownVectorAI_2(ownerLayerInterface, gameInput) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_UpDownVectorAI();
        local velocityInterfaceCompositeInterface = this.getOwnerLayerInterface_0();
        this.velocityInterface = velocityInterfaceCompositeInterface.getVelocityProperties_0();
        this.velocityInterface.getVelocityYBasicDecimalP_0().setint_1(0);
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        local y = ::jint(this.getOwnerLayerInterface_0().getHeight_0() * 270);
        if ((this.index < 5)) {
            local basicDecimal = this.velocityInterface.getVelocityYBasicDecimalP_0();
            basicDecimal.setint_1(0);
            basicDecimal.addint_1(y);
            this.index += (this.index != 2147483647 ? 1 : -4294967295);
        } else if ((this.index < 10)) {
            local basicDecimal = this.velocityInterface.getVelocityYBasicDecimalP_0();
            basicDecimal.setint_1(0);
            basicDecimal.subtractint_1(y);
            this.index += (this.index != 2147483647 ? 1 : -4294967295);
        } else {
            this.index = 0;
            this.processAI_1(allBinaryLayerManager);
        }
    }
}



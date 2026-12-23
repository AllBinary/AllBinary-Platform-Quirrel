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
// package org.allbinary.game.ag.ai.tactical

::LurchAI <- class(::BasicAI) {
    static jclassname = "LurchAI";
    static jpackage = "org.allbinary.game.ag.ai.tactical";
    static jinterfaces = " ";
    currentRelativeAngle = 0;
    currentSpeed = 0;

    function initFields_LurchAI() {
        this.currentRelativeAngle = 0;
        ;
    }
    

    function jinit_LurchAI_2(ownerLayerInterface, gameInput) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_LurchAI();
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        if ((this.currentSpeed == ::jint(-1))) {
            this.currentSpeed = 5;
        } else {
            this.currentSpeed = ::jint(-1);
        }
        local ownerLayerInterface = this.getOwnerLayerInterface_0();
        local x = ownerLayerInterface.getXP_0();
        if ((::jint(ownerLayerInterface.getXP_0() - this.currentSpeed) <= 0)) {
            this.reverse_0();
            this.drop_0();
        }
        if ((::jint(ownerLayerInterface.getX2_0() + this.currentSpeed) > ::DisplayInfoSingleton.getInstance_0().getLastWidth_0())) {
            this.reverse_0();
            this.accelerate_0();
            this.drop_0();
        }
        if ((this.currentRelativeAngle == 0)) {
            x = ::jint(x + this.currentSpeed);
        } else if ((this.currentRelativeAngle == 180)) {
            x = ::jint(x - this.currentSpeed);
        }
        ownerLayerInterface.setPosition_3(x, ownerLayerInterface.getYP_0(), ownerLayerInterface.getZP_0());
        if ((this.currentRelativeAngle == 0)) {
            ::BasicAI.processKeyAI_1.call(this, ::Canvas.staticGet_KEY_NUM0());
        } else if ((this.currentRelativeAngle == 180)) {
            ::BasicAI.processKeyAI_1.call(this, ::Canvas.staticGet_KEY_POUND());
        }
    }
    

    function reverse_0() {
        if ((this.currentRelativeAngle == 180)) {
            this.currentRelativeAngle = 0;
        } else if ((this.currentRelativeAngle == 0)) {
            this.currentRelativeAngle = 180;
        }
    }
    

    function accelerate_0() {
        if ((this.currentSpeed < 20)) {
            this.currentSpeed += (this.currentSpeed != 2147483647 ? 1 : -4294967295);
        }
    }
    

    function drop_0() {
        local ownerLayerInterface = this.getOwnerLayerInterface_0();
        local y = ownerLayerInterface.getYP_0();
        if ((::jint(ownerLayerInterface.getY2_0() + ownerLayerInterface.getHeight_0()) > ::DisplayInfoSingleton.getInstance_0().getLastHeight_0())) {
            y = 0;
        } else {
            y = ::jint(y + ::jint(ownerLayerInterface.getHeight_0() + 1));
        }
        ownerLayerInterface.setPosition_3(ownerLayerInterface.getXP_0(), y, ownerLayerInterface.getZP_0());
    }
}



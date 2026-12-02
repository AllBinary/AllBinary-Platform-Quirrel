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

::ScrollOverAllowOutsideAtEndAI <- class(::BasicAI) {
    static jclassname = "ScrollOverAllowOutsideAtEndAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";

    function initFields_ScrollOverAllowOutsideAtEndAI() {
    }
    

    function jinit_ScrollOverAllowOutsideAtEndAI_2(ownerLayerInterface, gameInput) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_ScrollOverAllowOutsideAtEndAI();
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        local ownerLayerInterface = this.getOwnerLayerInterface_0();
        local x = ownerLayerInterface.getXP_0();
        local y = ownerLayerInterface.getYP_0();
        local width = ownerLayerInterface.getWidth_0();
        local height = ownerLayerInterface.getHeight_0();
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        if ((x > displayInfo.getLastWidth_0())) {
            ownerLayerInterface.setPosition_3(::jint(-width), y, ownerLayerInterface.getZP_0());
        }
        if ((y > displayInfo.getLastHeight_0())) {
            ownerLayerInterface.setPosition_3(x, ::jint(-height), ownerLayerInterface.getZP_0());
        }
        if ((x < ::jint(-width))) {
            ownerLayerInterface.setPosition_3(::jint(displayInfo.getLastWidth_0() + width), y, ownerLayerInterface.getZP_0());
        }
        if ((y < ::jint(-height))) {
            ownerLayerInterface.setPosition_3(x, ::jint(displayInfo.getLastHeight_0() + height), ownerLayerInterface.getZP_0());
        }
    }
}



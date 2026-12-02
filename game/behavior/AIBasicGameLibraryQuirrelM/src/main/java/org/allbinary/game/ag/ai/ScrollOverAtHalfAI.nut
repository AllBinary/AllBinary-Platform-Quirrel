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

::ScrollOverAtHalfAI <- class(::BasicAI) {
    static jclassname = "ScrollOverAtHalfAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";

    function initFields_ScrollOverAtHalfAI() {
    }
    

    function jinit_ScrollOverAtHalfAI_2(ownerLayerInterface, gameInput) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_ScrollOverAtHalfAI();
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        local ownerLayerInterface = this.getOwnerLayerInterface_0();
        local x = ownerLayerInterface.getXP_0();
        local y = ownerLayerInterface.getYP_0();
        local halfWidth = ownerLayerInterface.getHalfWidth_0();
        local halfHeight = ownerLayerInterface.getHalfHeight_0();
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        if ((x > ::jint(displayInfo.getLastWidth_0() - halfWidth))) {
            ownerLayerInterface.setPosition_3(::jint(halfWidth + 1), y, ownerLayerInterface.getZP_0());
        }
        if ((y > ::jint(displayInfo.getLastHeight_0() - halfHeight))) {
            ownerLayerInterface.setPosition_3(x, ::jint(halfHeight + 1), ownerLayerInterface.getZP_0());
        }
        if ((x < ::jint(-halfWidth))) {
            ownerLayerInterface.setPosition_3(::jint(displayInfo.getLastWidth_0() - halfWidth), y, ownerLayerInterface.getZP_0());
        }
        if ((y < ::jint(-halfHeight))) {
            ownerLayerInterface.setPosition_3(x, ::jint(displayInfo.getLastHeight_0() - halfHeight), ownerLayerInterface.getZP_0());
        }
    }
}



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

::ArrayAI <- class(::BasicAI) {
    static jclassname = "ArrayAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    artificialIntelligenceInterfaceArray = null;

    function initFields_ArrayAI() {
        ;
    }
    

    function jinit_ArrayAI_3(artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_ArrayAI();
        this.artificialIntelligenceInterfaceArray = artificialIntelligenceInterface;
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        local size = this.artificialIntelligenceInterfaceArray.len();
        for (local index = 0; (index < size); index++) {
            this.artificialIntelligenceInterfaceArray[index].processAI_1(allBinaryLayerManager);
        }
    }
    

    function getArtificialIntelligenceInterface_0() {
        return this.artificialIntelligenceInterfaceArray;
    }
}



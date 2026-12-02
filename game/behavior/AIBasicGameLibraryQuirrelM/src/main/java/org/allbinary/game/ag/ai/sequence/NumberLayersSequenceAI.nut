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
// package org.allbinary.game.ag.ai.sequence

::NumberLayersSequenceAI <- class(::SequenceAI) {
    static jclassname = "NumberLayersSequenceAI";
    static jpackage = "org.allbinary.game.ag.ai.sequence";
    static jinterfaces = " ";
    numberOfLayersLeft = 0;

    function initFields_NumberLayersSequenceAI() {
        ;
    }
    

    function jinit_NumberLayersSequenceAI_4(numberOfEnemiesLeft, artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        ::SequenceAI.jinit_SequenceAI_3.call(this, artificialIntelligenceInterface, ownerLayerInterface, gameInput);
        this.initFields_NumberLayersSequenceAI();
        this.numberOfLayersLeft = numberOfEnemiesLeft;
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        if ((this.getIndex_0() == 0)) {
            if ((allBinaryLayerManager.getSize_0() < this.numberOfLayersLeft)) {
                this.setIndex_1(1);
            }
        }
        ::SequenceAI.processAI_1.call(this, allBinaryLayerManager);
    }
}



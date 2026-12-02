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

::ComboSequenceAI <- class(::SequenceAI) {
    static jclassname = "ComboSequenceAI";
    static jpackage = "org.allbinary.game.ag.ai.sequence";
    static jinterfaces = " ";

    function initFields_ComboSequenceAI() {
    }
    

    function jinit_ComboSequenceAI_3(artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        ::SequenceAI.jinit_SequenceAI_3.call(this, artificialIntelligenceInterface, ownerLayerInterface, gameInput);
        this.initFields_ComboSequenceAI();
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        local artificialIntelligenceInterfaceArray = this.getArtificialIntelligenceInterface_0();
        local size = artificialIntelligenceInterfaceArray.len();
        for (local index = 0; (index < size); index++) {
            this.setIndex_1(index);
            ::SequenceAI.processAI_1.call(this, allBinaryLayerManager);
        }
    }
}



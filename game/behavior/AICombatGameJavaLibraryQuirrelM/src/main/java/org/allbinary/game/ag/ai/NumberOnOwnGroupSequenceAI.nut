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

::NumberOnOwnGroupSequenceAI <- class(::SequenceAI) {
    static jclassname = "NumberOnOwnGroupSequenceAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    numberOnSameTeam = null;

    function initFields_NumberOnOwnGroupSequenceAI() {
        ;
    }
    

    function jinit_NumberOnOwnGroupSequenceAI_4(numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        ::SequenceAI.jinit_SequenceAI_3.call(this, artificialIntelligenceInterface, ownerLayerInterface, gameInput);
        this.initFields_NumberOnOwnGroupSequenceAI();
        this.numberOnSameTeam = numberOnSameTeam;
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        local layerInterface = this.getOwnerLayerInterface_0();
        local index = this.getIndex_0();
        if ((this.numberOnSameTeam.len() > index)) {
            local size = ::GroupLayerManagerListener.getInstance_0().getGroupSizeFromInterface_1(layerInterface);
            if ((::jcall(this.numberOnSameTeam[index], "intValue_0") > size)) {
                this.next_0();
            }
        }
        ::SequenceAI.processAI_1.call(this, allBinaryLayerManager);
    }
}



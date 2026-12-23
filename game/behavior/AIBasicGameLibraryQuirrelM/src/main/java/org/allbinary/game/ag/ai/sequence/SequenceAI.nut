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

::SequenceAI <- class(::ArrayAI) {
    static jclassname = "SequenceAI";
    static jpackage = "org.allbinary.game.ag.ai.sequence";
    static jinterfaces = " ";
    index = 0;

    function initFields_SequenceAI() {
        ;
    }
    function staticGet_SEQUENCE_AI() {
        if (!("SequenceAI.SEQUENCE_AI" in ::jstatic)) {
            ::jstatic["SequenceAI.SEQUENCE_AI"] <- null;
            ::jstatic["SequenceAI.SEQUENCE_AI"] <- "Sequence AI";
        }
        return ::jstatic["SequenceAI.SEQUENCE_AI"];
    }
    function staticSet_SEQUENCE_AI(value) {
        ::jstatic["SequenceAI.SEQUENCE_AI"] <- value;
        return value;
    };
    

    function jinit_SequenceAI_3(artificialIntelligenceInterfaceArray, ownerLayerInterface, gameInput) {
        ::ArrayAI.jinit_ArrayAI_3.call(this, artificialIntelligenceInterfaceArray, ownerLayerInterface, gameInput);
        this.initFields_SequenceAI();
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        this.getArtificialIntelligenceInterface_0()[this.index].processAI_1(allBinaryLayerManager);
    }
    

    function next_0() {
        this.index += (this.index != 2147483647 ? 1 : -4294967295);
        local artificialIntelligenceInterface = this.getSelectedArtificialIntelligenceInterface_0();
        if ((artificialIntelligenceInterface.getId_0() == ::ArtificialIntelligence.staticGet_AI_ID())) {
            local artificialIntelligenceTransitionInterface = artificialIntelligenceInterface;
            artificialIntelligenceTransitionInterface.transition_0();
        }
    }
    

    function getIndex_0() {
        return this.index;
    }
    

    function setIndex_1(index) {
        this.index = index;
    }
    

    function getSelectedArtificialIntelligenceInterface_0() {
        return this.getArtificialIntelligenceInterface_0()[this.index];
    }
    

    function getName_0() {
        return ::SequenceAI.staticGet_SEQUENCE_AI();
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::ArrayAI.toString_0.call(this));
        stringBuffer.append_1(" Selected AI: ");
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.getSelectedArtificialIntelligenceInterface_0()));
        return ::jcall(stringBuffer, "toString_0");
    }
}



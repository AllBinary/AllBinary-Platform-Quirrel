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

::NumberLayersSequenceAIFactory <- class(::JObject) {
    static jclassname = "NumberLayersSequenceAIFactory";
    static jpackage = "org.allbinary.game.ag.ai.sequence";
    static jinterfaces = " ";

    function initFields_NumberLayersSequenceAIFactory() {
    }

    function jinit_NumberLayersSequenceAIFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NumberLayersSequenceAIFactory();
        return this;
    }
    

    function getInstance_4(numberOfEnemiesLeft, artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        return ::NumberLayersSequenceAI().jinit_NumberLayersSequenceAI_4(numberOfEnemiesLeft, artificialIntelligenceInterface, ownerLayerInterface, gameInput);
    }
}



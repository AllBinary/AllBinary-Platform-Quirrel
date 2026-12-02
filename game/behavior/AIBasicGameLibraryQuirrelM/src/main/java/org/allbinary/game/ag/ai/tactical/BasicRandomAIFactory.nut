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

::BasicRandomAIFactory <- class(::JObject) {
    static jclassname = "BasicRandomAIFactory";
    static jpackage = "org.allbinary.game.ag.ai.tactical";
    static jinterfaces = " ArtificialIntelligenceInterfaceFactoryInterface ";

    function initFields_BasicRandomAIFactory() {
    }

    function jinit_BasicRandomAIFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicRandomAIFactory();
        return this;
    }
    

    function getInstance_3(hashtable, ownerLayerInterface, gameInput) {
        local visitor = hashtable.get_1(::BasicAI.staticGet_AI_VISITOR());
        if ((visitor == null)) {
            throw ::Exception().jinit_Exception_1("No Visitor Provided");
        }
        local inputProbability = hashtable.get_1(::InputProbability.staticGet_INPUT_PROBABILITY());
        return ::BasicRandomAI().jinit_BasicRandomAI_4(ownerLayerInterface, gameInput, inputProbability, visitor);
    }
}



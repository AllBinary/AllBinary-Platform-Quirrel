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

::DiveAndDirectionalTrackingAIFactory <- class(::JObject) {
    static jclassname = "DiveAndDirectionalTrackingAIFactory";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ArtificialIntelligenceInterfaceFactoryInterface ";

    function initFields_DiveAndDirectionalTrackingAIFactory() {
    }

    function jinit_DiveAndDirectionalTrackingAIFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DiveAndDirectionalTrackingAIFactory();
        return this;
    }
    

    function getInstance_3(hashtable, ownerLayerInterface, gameInput) {
        local visitorCanBeNull = hashtable.get_1(::BasicAI.staticGet_AI_VISITOR());
        if ((visitorCanBeNull == null)) {
            visitorCanBeNull = ::ThrustAIVisitorFactory.getInstance_0();
        }
        local hashtable2 = ::BasicProbabilityAIDataFactory().jinit_BasicProbabilityAIDataFactory_0().getInstance_0();
        hashtable2.put_2(::BasicAI.staticGet_AI_VISITOR(), ::LastKeyAIVisitorFactory.getInstance_0());
        local artificialIntelligenceInterface = ::BasicRandomAIFactory().jinit_BasicRandomAIFactory_0().getInstance_3(hashtable2, ownerLayerInterface, gameInput);
        return ::DiveAndDirectionalTrackingAI().jinit_DiveAndDirectionalTrackingAI_4(ownerLayerInterface, artificialIntelligenceInterface, gameInput, visitorCanBeNull);
    }
}



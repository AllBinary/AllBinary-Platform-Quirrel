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

::KeyPressesAIFactory <- class(::JObject) {
    static jclassname = "KeyPressesAIFactory";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ArtificialIntelligenceInterfaceFactoryInterface ";

    function initFields_KeyPressesAIFactory() {
    }

    function jinit_KeyPressesAIFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_KeyPressesAIFactory();
        return this;
    }
    

    function getInstance_3(hashtable, ownerLayerInterface, gameInput) {
        local isSingleKeyProcessing = ::InputFeatureFactory.getInstance_0().isSingleKeyProcessing_0();
        if (isSingleKeyProcessing) {
            return ::KeyPressesAI().jinit_KeyPressesAI_3(hashtable, ownerLayerInterface, gameInput);
        } else {
            return ::MultiKeyPressesAI().jinit_MultiKeyPressesAI_3(hashtable, ownerLayerInterface, gameInput);
        }
    }
}



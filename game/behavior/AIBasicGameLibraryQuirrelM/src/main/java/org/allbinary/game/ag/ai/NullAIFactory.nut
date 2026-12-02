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

::NullAIFactory <- class(::JObject) {
    static jclassname = "NullAIFactory";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ArtificialIntelligenceInterfaceFactoryInterface ";

    function initFields_NullAIFactory() {
    }

    function jinit_NullAIFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullAIFactory();
        return this;
    }
    function staticGet_NULL_AI() {
        if (!("NullAIFactory.NULL_AI" in ::jstatic)) {
            ::jstatic["NullAIFactory.NULL_AI"] <- null;
            ::jstatic["NullAIFactory.NULL_AI"] <- ::NullAI().jinit_NullAI_0();
        }
        return ::jstatic["NullAIFactory.NULL_AI"];
    }
    function staticSet_NULL_AI(value) {
        ::jstatic["NullAIFactory.NULL_AI"] <- value;
        return value;
    };
    

    function getInstance_3(hashtable, ownerLayerInterface, gameInput) {
        return ::NullAIFactory.staticGet_NULL_AI();
    }
    

    function getInstance_0() {
        return ::NullAIFactory.staticGet_NULL_AI();
    }
}



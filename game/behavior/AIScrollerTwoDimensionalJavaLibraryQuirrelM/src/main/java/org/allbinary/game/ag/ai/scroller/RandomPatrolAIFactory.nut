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
// package org.allbinary.game.ag.ai.scroller

::RandomPatrolAIFactory <- class(::JObject) {
    static jclassname = "RandomPatrolAIFactory";
    static jpackage = "org.allbinary.game.ag.ai.scroller";
    static jinterfaces = " ArtificialIntelligenceInterfaceFactoryInterface ";

    function initFields_RandomPatrolAIFactory() {
    }

    function jinit_RandomPatrolAIFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RandomPatrolAIFactory();
        return this;
    }
    

    function getInstance_3(hashtable, ownerLayerInterface, gameInput) {
        return ::RandomPatrolAI().jinit_RandomPatrolAI_3(hashtable, ownerLayerInterface, gameInput);
    }
}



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

::TerrainPatrolAIFactory <- class(::JObject) {
    static jclassname = "TerrainPatrolAIFactory";
    static jpackage = "org.allbinary.game.ag.ai.scroller";
    static jinterfaces = " ArtificialIntelligenceInterfaceFactoryInterface ";

    function initFields_TerrainPatrolAIFactory() {
    }

    function jinit_TerrainPatrolAIFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TerrainPatrolAIFactory();
        return this;
    }
    

    function getInstance_3(hashtable, ownerLayerInterface, gameInput) {
        hashtable.put_2(::BasePatrolAI.staticGet_MAX_DISTANCE(), ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(220));
        return ::TerrainPatrolAI().jinit_TerrainPatrolAI_3(hashtable, ownerLayerInterface, gameInput);
    }
}



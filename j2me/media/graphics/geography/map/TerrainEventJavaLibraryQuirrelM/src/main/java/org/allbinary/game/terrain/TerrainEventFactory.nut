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
// package org.allbinary.game.terrain

::TerrainEventFactory <- class(::JObject) {
    static jclassname = "TerrainEventFactory";
    static jpackage = "org.allbinary.game.terrain";
    static jinterfaces = " AllBinaryEventObjectFactoryInterface ";

    function initFields_TerrainEventFactory() {
    }
    

    function jinit_TerrainEventFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TerrainEventFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::TerrainEvent().jinit_TerrainEvent_1(::NullUtil.getInstance_0().NULL_OBJECT);
    }
}



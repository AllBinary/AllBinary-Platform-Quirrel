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

::TerrainEventCircularStaticPool <- class(::JObject) {
    static jclassname = "TerrainEventCircularStaticPool";
    static jpackage = "org.allbinary.game.terrain";
    static jinterfaces = " ";
    static jclinitstate = [0, "TerrainEventCircularStaticPool"];
    EVENT_POOL = null;

    function initFields_TerrainEventCircularStaticPool() {
        this.EVENT_POOL = ::AllBinaryEventCircularPool().jinit_AllBinaryEventCircularPool_1(20);
    }

    function jinit_TerrainEventCircularStaticPool_0() {
        if (::TerrainEventCircularStaticPool.jclinitstate[0] != 3) ::jclinit(::TerrainEventCircularStaticPool);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TerrainEventCircularStaticPool();
        return this;
    }
    function staticGet_instance() {
        if (::TerrainEventCircularStaticPool.jclinitstate[0] != 3) {
            ::jclinit(::TerrainEventCircularStaticPool);
            if (!("TerrainEventCircularStaticPool.instance" in ::jstatic)) {
                ::jstatic["TerrainEventCircularStaticPool.instance"] <- null;
                ::jstatic["TerrainEventCircularStaticPool.instance"] <- ::TerrainEventCircularStaticPool().jinit_TerrainEventCircularStaticPool_0();
            }
        }
        return ::jstatic["TerrainEventCircularStaticPool.instance"];
    }
    function staticSet_instance(value) {
        if (::TerrainEventCircularStaticPool.jclinitstate[0] != 3) ::jclinit(::TerrainEventCircularStaticPool);
        ::jstatic["TerrainEventCircularStaticPool.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TerrainEventCircularStaticPool, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TerrainEventCircularStaticPool.staticGet_instance();
    }
    

    function init_0() {
        this.EVENT_POOL.initAllBinaryEventCircularPool_1(::TerrainEventFactory().jinit_TerrainEventFactory_0());
    }
    

    function getNext_1(basicTerrainInfo) {
        local trackingEvent = this.EVENT_POOL.getNextInstance_0();
        trackingEvent.setBasicTerrainInfoForCircularStaticPool_1(basicTerrainInfo);
        return trackingEvent;
    }
}



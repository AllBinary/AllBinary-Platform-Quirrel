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
// package org.allbinary.game.tracking

::TrackingEventCircularStaticPool <- class(::JObject) {
    static jclassname = "TrackingEventCircularStaticPool";
    static jpackage = "org.allbinary.game.tracking";
    static jinterfaces = " ";
    static jclinitstate = [0, "TrackingEventCircularStaticPool"];
    EVENT_POOL = null;

    function initFields_TrackingEventCircularStaticPool() {
        this.EVENT_POOL = ::AllBinaryEventCircularPool().jinit_AllBinaryEventCircularPool_1(20);
    }

    function jinit_TrackingEventCircularStaticPool_0() {
        if (::TrackingEventCircularStaticPool.jclinitstate[0] != 3) ::jclinit(::TrackingEventCircularStaticPool);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TrackingEventCircularStaticPool();
        return this;
    }
    function staticGet_instance() {
        if (::TrackingEventCircularStaticPool.jclinitstate[0] != 3) {
            ::jclinit(::TrackingEventCircularStaticPool);
            if (!("TrackingEventCircularStaticPool.instance" in ::jstatic)) {
                ::jstatic["TrackingEventCircularStaticPool.instance"] <- null;
                ::jstatic["TrackingEventCircularStaticPool.instance"] <- ::TrackingEventCircularStaticPool().jinit_TrackingEventCircularStaticPool_0();
            }
        }
        return ::jstatic["TrackingEventCircularStaticPool.instance"];
    }
    function staticSet_instance(value) {
        if (::TrackingEventCircularStaticPool.jclinitstate[0] != 3) ::jclinit(::TrackingEventCircularStaticPool);
        ::jstatic["TrackingEventCircularStaticPool.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TrackingEventCircularStaticPool, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TrackingEventCircularStaticPool.staticGet_instance();
    }
    

    function init_0() {
        this.EVENT_POOL.initAllBinaryEventCircularPool_1(::TrackingEventFactory().jinit_TrackingEventFactory_0());
    }
    

    function getNextInstance_1(layerInterface) {
        local trackingEvent = this.EVENT_POOL.getNextInstance_0();
        trackingEvent.setLayerInterfaceForCircularStaticPool_1(layerInterface);
        return trackingEvent;
    }
}



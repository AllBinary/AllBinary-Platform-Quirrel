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
// package org.allbinary.game.combat.destroy.event

::DestroyEventCircularStaticPool <- class(::JObject) {
    static jclassname = "DestroyEventCircularStaticPool";
    static jpackage = "org.allbinary.game.combat.destroy.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "DestroyEventCircularStaticPool"];
    EVENT_POOL = null;

    function initFields_DestroyEventCircularStaticPool() {
        this.EVENT_POOL = ::AllBinaryEventCircularPool().jinit_AllBinaryEventCircularPool_1(20);
    }
    function staticGet_instance() {
        if (::DestroyEventCircularStaticPool.jclinitstate[0] != 3) {
            ::jclinit(::DestroyEventCircularStaticPool);
            if (!("DestroyEventCircularStaticPool.instance" in ::jstatic)) {
                ::jstatic["DestroyEventCircularStaticPool.instance"] <- null;
                ::jstatic["DestroyEventCircularStaticPool.instance"] <- ::DestroyEventCircularStaticPool().jinit_DestroyEventCircularStaticPool_0();
            }
        }
        return ::jstatic["DestroyEventCircularStaticPool.instance"];
    }
    function staticSet_instance(value) {
        if (::DestroyEventCircularStaticPool.jclinitstate[0] != 3) ::jclinit(::DestroyEventCircularStaticPool);
        ::jstatic["DestroyEventCircularStaticPool.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DestroyEventCircularStaticPool, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DestroyEventCircularStaticPool.staticGet_instance();
    }
    

    function jinit_DestroyEventCircularStaticPool_0() {
        if (::DestroyEventCircularStaticPool.jclinitstate[0] != 3) ::jclinit(::DestroyEventCircularStaticPool);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DestroyEventCircularStaticPool();
        return this;
    }
    

    function init_1(combatGameCanvas) {
        this.EVENT_POOL.initAllBinaryEventCircularPool_1(::DestroyEventFactory().jinit_DestroyEventFactory_1(combatGameCanvas));
    }
    

    function getInstanceForLayer_1(layerInterface) {
        local destroyedEvent = this.EVENT_POOL.getNextInstance_0();
        destroyedEvent.setLayerInterfaceForCircularStaticPool_1(layerInterface);
        return destroyedEvent;
    }
}



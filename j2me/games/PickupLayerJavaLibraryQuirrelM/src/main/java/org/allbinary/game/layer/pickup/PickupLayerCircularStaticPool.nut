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
// package org.allbinary.game.layer.pickup

::PickupLayerCircularStaticPool <- class(::AllBinaryLayerCircularPool) {
    static jclassname = "PickupLayerCircularStaticPool";
    static jpackage = "org.allbinary.game.layer.pickup";
    static jinterfaces = " ";
    static jclinitstate = [0, "PickupLayerCircularStaticPool"];

    function initFields_PickupLayerCircularStaticPool() {
    }
    function staticGet_SINGLETON() {
        if (::PickupLayerCircularStaticPool.jclinitstate[0] != 3) {
            ::jclinit(::PickupLayerCircularStaticPool);
            if (!("PickupLayerCircularStaticPool.SINGLETON" in ::jstatic)) {
                ::jstatic["PickupLayerCircularStaticPool.SINGLETON"] <- null;
                ::jstatic["PickupLayerCircularStaticPool.SINGLETON"] <- ::PickupLayerCircularStaticPool().jinit_PickupLayerCircularStaticPool_0();
            }
        }
        return ::jstatic["PickupLayerCircularStaticPool.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::PickupLayerCircularStaticPool.jclinitstate[0] != 3) ::jclinit(::PickupLayerCircularStaticPool);
        ::jstatic["PickupLayerCircularStaticPool.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PickupLayerCircularStaticPool, ["SINGLETON"]);
    }
    

    function jinit_PickupLayerCircularStaticPool_0() {
        if (::PickupLayerCircularStaticPool.jclinitstate[0] != 3) ::jclinit(::PickupLayerCircularStaticPool);
        ::AllBinaryLayerCircularPool.jinit_AllBinaryLayerCircularPool_0.call(this);
        this.initFields_PickupLayerCircularStaticPool();
        return this;
    }
    

    function getInstance_0() {
        return ::PickupLayerCircularStaticPool.staticGet_SINGLETON();
    }
    

    function getInstanceXYZ_4(pickedUpLayerInterfaceFactoryInterface, x, y, z) {
        local pickupLayer = this.getNextInstance_0();
        pickupLayer.initXYZ_3(x, y, z);
        pickupLayer.init_2(pickedUpLayerInterfaceFactoryInterface, pickedUpLayerInterfaceFactoryInterface.getAnimationInterface_0());
        return pickupLayer;
    }
}



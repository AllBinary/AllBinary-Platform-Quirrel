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
// package org.allbinary.game.ag.layer.weapon.mine

::MineLayerCircularStaticPool <- class(::JObject) {
    static jclassname = "MineLayerCircularStaticPool";
    static jpackage = "org.allbinary.game.ag.layer.weapon.mine";
    static jinterfaces = " ";

    function initFields_MineLayerCircularStaticPool() {
    }

    function jinit_MineLayerCircularStaticPool_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MineLayerCircularStaticPool();
        return this;
    }
    function staticGet_WEAPON_LAYER_CIRCULAR_STATIC_POOL() {
        if (!("MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL" in ::jstatic)) {
            ::jstatic["MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL"] <- null;
            ::jstatic["MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL"] <- ::WeaponLayerCircularPool().jinit_WeaponLayerCircularPool_0();
        }
        return ::jstatic["MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL"];
    }
    function staticSet_WEAPON_LAYER_CIRCULAR_STATIC_POOL(value) {
        ::jstatic["MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL"] <- value;
        return value;
    };
    

    function init_1(viewPositionFactoryInterface) {
        ::MineCountedPickedUpLayerInterfaceFactory.init_0();
        ::MineLayerCircularStaticPool.staticGet_WEAPON_LAYER_CIRCULAR_STATIC_POOL().initAllBinaryLayerCircularPool_2(::MineLayerFactory().jinit_MineLayerFactory_1(viewPositionFactoryInterface), 20);
    }
    

    function getInstance_0() {
        return ::MineLayerCircularStaticPool.staticGet_WEAPON_LAYER_CIRCULAR_STATIC_POOL();
    }
}



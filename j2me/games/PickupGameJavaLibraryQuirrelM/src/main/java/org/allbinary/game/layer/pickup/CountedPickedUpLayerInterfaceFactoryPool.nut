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

::CountedPickedUpLayerInterfaceFactoryPool <- class(::JObject) {
    static jclassname = "CountedPickedUpLayerInterfaceFactoryPool";
    static jpackage = "org.allbinary.game.layer.pickup";
    static jinterfaces = " ";
    static jclinitstate = [0, "CountedPickedUpLayerInterfaceFactoryPool"];
    list = null;

    function initFields_CountedPickedUpLayerInterfaceFactoryPool() {
        ;
    }
    function staticGet_SINGLETON() {
        if (::CountedPickedUpLayerInterfaceFactoryPool.jclinitstate[0] != 3) {
            ::jclinit(::CountedPickedUpLayerInterfaceFactoryPool);
            if (!("CountedPickedUpLayerInterfaceFactoryPool.SINGLETON" in ::jstatic)) {
                ::jstatic["CountedPickedUpLayerInterfaceFactoryPool.SINGLETON"] <- null;
                ::jstatic["CountedPickedUpLayerInterfaceFactoryPool.SINGLETON"] <- ::CountedPickedUpLayerInterfaceFactoryPool().jinit_CountedPickedUpLayerInterfaceFactoryPool_0();
            }
        }
        return ::jstatic["CountedPickedUpLayerInterfaceFactoryPool.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::CountedPickedUpLayerInterfaceFactoryPool.jclinitstate[0] != 3) ::jclinit(::CountedPickedUpLayerInterfaceFactoryPool);
        ::jstatic["CountedPickedUpLayerInterfaceFactoryPool.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CountedPickedUpLayerInterfaceFactoryPool, ["SINGLETON"]);
    }
    

    function jinit_CountedPickedUpLayerInterfaceFactoryPool_0() {
        if (::CountedPickedUpLayerInterfaceFactoryPool.jclinitstate[0] != 3) ::jclinit(::CountedPickedUpLayerInterfaceFactoryPool);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CountedPickedUpLayerInterfaceFactoryPool();
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function getList_0() {
        return this.list;
    }
    

    function getInstance_0() {
        return ::CountedPickedUpLayerInterfaceFactoryPool.staticGet_SINGLETON();
    }
    

    function init_0() {
        if (::CountedPickedUpLayerInterfaceFactoryPool.jclinitstate[0] != 3) ::jclinit(::CountedPickedUpLayerInterfaceFactoryPool);
        ::CountedPickedUpLayerInterfaceFactoryPool.staticSet_SINGLETON(::CountedPickedUpLayerInterfaceFactoryPool().jinit_CountedPickedUpLayerInterfaceFactoryPool_0());
    }
}



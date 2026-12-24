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
// package org.allbinary.game.ag.layer.pickup.life

::LifePickedUpLayerInterfaceFactory <- class(::PickedUpLayerInterfaceFactory) {
    static jclassname = "LifePickedUpLayerInterfaceFactory";
    static jpackage = "org.allbinary.game.ag.layer.pickup.life";
    static jinterfaces = " PickupProcessorInterface ";
    static jclinitstate = [0, "LifePickedUpLayerInterfaceFactory"];
    pool = null;

    function initFields_LifePickedUpLayerInterfaceFactory() {
        this.pool = ::LifeLayerCircularStaticPool().jinit_LifeLayerCircularStaticPool_2(::LifeLayerFactory().jinit_LifeLayerFactory_0(), 1);
    }
    function staticGet_pickedUpLayerInterfaceFactoryInterface() {
        if (::LifePickedUpLayerInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::LifePickedUpLayerInterfaceFactory);
            if (!("LifePickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface" in ::jstatic)) {
                ::jstatic["LifePickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"] <- null;
                ::jstatic["LifePickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"] <- ::CountedPickedUpLayerInterfaceFactory.staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY();
            }
        }
        return ::jstatic["LifePickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"];
    }
    function staticSet_pickedUpLayerInterfaceFactoryInterface(value) {
        if (::LifePickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::LifePickedUpLayerInterfaceFactory);
        ::jstatic["LifePickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LifePickedUpLayerInterfaceFactory, ["pickedUpLayerInterfaceFactoryInterface"]);
    }
    

    function init_0() {
        if (::LifePickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::LifePickedUpLayerInterfaceFactory);
        ::LifePickedUpLayerInterfaceFactory.staticSet_pickedUpLayerInterfaceFactoryInterface(::LifePickedUpLayerInterfaceFactory().jinit_LifePickedUpLayerInterfaceFactory_0());
    }
    

    function jinit_LifePickedUpLayerInterfaceFactory_0() {
        if (::LifePickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::LifePickedUpLayerInterfaceFactory);
        ::PickedUpLayerInterfaceFactory.jinit_PickedUpLayerInterfaceFactory_3.call(this, ::PickedUpLayerTypeFactory.getInstance_0().LIFE, ::IconLayerFactory.getInstance_3(::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(::LifeResources.getInstance_0().RESOURCE).getInstance_1(0), 10, 10), ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(::LifeResources.getInstance_0().RESOURCE).getInstance_1(0));
        this.initFields_LifePickedUpLayerInterfaceFactory();
        return this;
    }
    

    function getTotal_0() {
        return 1;
    }
    

    function getInstance_0() {
        return ::LifePickedUpLayerInterfaceFactory.staticGet_pickedUpLayerInterfaceFactoryInterface();
    }
    

    function process_1(sourceLayerInterface) {
        this.pool.visit_1(sourceLayerInterface);
    }
}



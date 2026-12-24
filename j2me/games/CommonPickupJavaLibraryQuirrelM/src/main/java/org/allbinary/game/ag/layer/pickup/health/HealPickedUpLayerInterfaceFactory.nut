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
// package org.allbinary.game.ag.layer.pickup.health

::HealPickedUpLayerInterfaceFactory <- class(::PickedUpLayerInterfaceFactory) {
    static jclassname = "HealPickedUpLayerInterfaceFactory";
    static jpackage = "org.allbinary.game.ag.layer.pickup.health";
    static jinterfaces = " PickupProcessorInterface ";
    static jclinitstate = [0, "HealPickedUpLayerInterfaceFactory"];
    pool = null;

    function initFields_HealPickedUpLayerInterfaceFactory() {
        this.pool = ::HealLayerCircularStaticPool().jinit_HealLayerCircularStaticPool_2(::HealLayerFactory().jinit_HealLayerFactory_0(), 1);
    }
    function staticGet_pickedUpLayerInterfaceFactoryInterface() {
        if (::HealPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::HealPickedUpLayerInterfaceFactory);
            if (!("HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface" in ::jstatic)) {
                ::jstatic["HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"] <- null;
                ::jstatic["HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"] <- ::CountedPickedUpLayerInterfaceFactory.staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY();
            }
        }
        return ::jstatic["HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"];
    }
    function staticSet_pickedUpLayerInterfaceFactoryInterface(value) {
        if (::HealPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::HealPickedUpLayerInterfaceFactory);
        ::jstatic["HealPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HealPickedUpLayerInterfaceFactory, ["pickedUpLayerInterfaceFactoryInterface"]);
    }
    

    function init_0() {
        if (::HealPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::HealPickedUpLayerInterfaceFactory);
        ::HealPickedUpLayerInterfaceFactory.staticSet_pickedUpLayerInterfaceFactoryInterface(::HealPickedUpLayerInterfaceFactory().jinit_HealPickedUpLayerInterfaceFactory_0());
    }
    

    function jinit_HealPickedUpLayerInterfaceFactory_0() {
        if (::HealPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::HealPickedUpLayerInterfaceFactory);
        ::PickedUpLayerInterfaceFactory.jinit_PickedUpLayerInterfaceFactory_3.call(this, ::PickedUpLayerTypeFactory.getInstance_0().HEAL, ::IconLayerFactory.getInstance_3(::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(::HealthResources.getInstance_0().RESOURCE).getInstance_1(0), 10, 10), ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(::HealthResources.getInstance_0().RESOURCE).getInstance_1(0));
        this.initFields_HealPickedUpLayerInterfaceFactory();
        return this;
    }
    

    function getTotal_0() {
        return 1;
    }
    

    function getInstance_0() {
        return ::HealPickedUpLayerInterfaceFactory.staticGet_pickedUpLayerInterfaceFactoryInterface();
    }
    

    function process_1(sourceLayerInterface) {
        this.pool.visit_1(sourceLayerInterface);
    }
}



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
// package org.allbinary.game.ag.layer.pickup.points

::Points30kPickedUpLayerInterfaceFactory <- class(::PickedUpLayerInterfaceFactory) {
    static jclassname = "Points30kPickedUpLayerInterfaceFactory";
    static jpackage = "org.allbinary.game.ag.layer.pickup.points";
    static jinterfaces = " PickupProcessorInterface ";
    static jclinitstate = [0, "Points30kPickedUpLayerInterfaceFactory"];
    pool = null;

    function initFields_Points30kPickedUpLayerInterfaceFactory() {
        this.pool = ::PointsLayerCircularStaticPool().jinit_PointsLayerCircularStaticPool_2(::PointsLayerFactory().jinit_PointsLayerFactory_1(::jint(::GameConfigurationUtil.getInstance_0().getCompetitionValue_0() * 30000)), 1);
    }
    function staticGet_pickedUpLayerInterfaceFactoryInterface() {
        if (::Points30kPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::Points30kPickedUpLayerInterfaceFactory);
            if (!("Points30kPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface" in ::jstatic)) {
                ::jstatic["Points30kPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"] <- null;
                ::jstatic["Points30kPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"] <- ::CountedPickedUpLayerInterfaceFactory.staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY();
            }
        }
        return ::jstatic["Points30kPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"];
    }
    function staticSet_pickedUpLayerInterfaceFactoryInterface(value) {
        if (::Points30kPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::Points30kPickedUpLayerInterfaceFactory);
        ::jstatic["Points30kPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Points30kPickedUpLayerInterfaceFactory, ["pickedUpLayerInterfaceFactoryInterface"]);
    }
    

    function init_0() {
        if (::Points30kPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::Points30kPickedUpLayerInterfaceFactory);
        ::Points30kPickedUpLayerInterfaceFactory.staticSet_pickedUpLayerInterfaceFactoryInterface(::Points30kPickedUpLayerInterfaceFactory().jinit_Points30kPickedUpLayerInterfaceFactory_0());
    }
    

    function jinit_Points30kPickedUpLayerInterfaceFactory_0() {
        if (::Points30kPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::Points30kPickedUpLayerInterfaceFactory);
        ::PickedUpLayerInterfaceFactory.jinit_PickedUpLayerInterfaceFactory_3.call(this, ::PickedUpLayerTypeFactory.getInstance_0().POINTS, ::IconLayerFactory.getInstance_3(::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(::PointsResources.getInstance_0().RESOURCE_3).getInstance_1(0), 10, 10), ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(::PointsResources.getInstance_0().RESOURCE_3).getInstance_1(0));
        this.initFields_Points30kPickedUpLayerInterfaceFactory();
        return this;
    }
    

    function getTotal_0() {
        return 1;
    }
    

    function getInstance_0() {
        return ::Points30kPickedUpLayerInterfaceFactory.staticGet_pickedUpLayerInterfaceFactoryInterface();
    }
    

    function process_1(sourceLayerInterface) {
        this.pool.visit_1(sourceLayerInterface);
    }
}



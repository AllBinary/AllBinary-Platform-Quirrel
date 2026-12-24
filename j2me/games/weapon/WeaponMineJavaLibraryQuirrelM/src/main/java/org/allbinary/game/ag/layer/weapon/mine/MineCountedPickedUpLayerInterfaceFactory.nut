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

::MineCountedPickedUpLayerInterfaceFactory <- class(::CountedPickedUpLayerInterfaceFactory) {
    static jclassname = "MineCountedPickedUpLayerInterfaceFactory";
    static jpackage = "org.allbinary.game.ag.layer.weapon.mine";
    static jinterfaces = " ";
    static jclinitstate = [0, "MineCountedPickedUpLayerInterfaceFactory"];
    weaponLayerCircularStaticPool = null;
    weaponProperties = null;
    smallIntegerSingletonFactory = null;

    function initFields_MineCountedPickedUpLayerInterfaceFactory() {
        this.weaponLayerCircularStaticPool = ::MineLayerCircularStaticPool.getInstance_0();
        this.weaponProperties = ::WeaponProperties().jinit_WeaponProperties_5(-1, -1, 0, 8000, ::jshort(10));
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
    }
    function staticGet_pickedUpLayerInterfaceFactoryInterface() {
        if (::MineCountedPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::MineCountedPickedUpLayerInterfaceFactory);
            if (!("MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface" in ::jstatic)) {
                ::jstatic["MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"] <- null;
                ::jstatic["MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"] <- ::CountedPickedUpLayerInterfaceFactory.staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY();
            }
        }
        return ::jstatic["MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"];
    }
    function staticSet_pickedUpLayerInterfaceFactoryInterface(value) {
        if (::MineCountedPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::MineCountedPickedUpLayerInterfaceFactory);
        ::jstatic["MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MineCountedPickedUpLayerInterfaceFactory, ["pickedUpLayerInterfaceFactoryInterface"]);
    }
    

    function init_0() {
        if (::MineCountedPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::MineCountedPickedUpLayerInterfaceFactory);
        ::MineCountedPickedUpLayerInterfaceFactory.staticSet_pickedUpLayerInterfaceFactoryInterface(::MineCountedPickedUpLayerInterfaceFactory().jinit_MineCountedPickedUpLayerInterfaceFactory_0());
    }
    

    function jinit_MineCountedPickedUpLayerInterfaceFactory_0() {
        if (::MineCountedPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::MineCountedPickedUpLayerInterfaceFactory);
        ::CountedPickedUpLayerInterfaceFactory.jinit_CountedPickedUpLayerInterfaceFactory_3.call(this, ::PickedUpLayerTypeFactory.getInstance_0().MINE, ::IconLayerFactory.getInstance_3(::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(::MineWeaponResources.getInstance_0().DROP_ICON_RESOURCE).getInstance_1(0), 10, 10), ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(::MineWeaponResources.getInstance_0().DROP_RESOURCE).getInstance_1(0));
        this.initFields_MineCountedPickedUpLayerInterfaceFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::MineCountedPickedUpLayerInterfaceFactory.staticGet_pickedUpLayerInterfaceFactoryInterface();
    }
    

    function getTotal_0() {
        return 3;
    }
    

    function getNextInstance_4(hashtable, x, y, z) {
        local sourceLayerInterface = hashtable.get_1(this.smallIntegerSingletonFactory.getAt_1(0));
        local angle = hashtable.get_1(this.smallIntegerSingletonFactory.getAt_1(1));
        local scoreableInterface = sourceLayerInterface;
        return this.weaponLayerCircularStaticPool.getInstanceWeaponLayer_8(sourceLayerInterface, x, y, z, ::jcall(angle, "intValue_0"), 0, this.weaponProperties, scoreableInterface);
    }
}



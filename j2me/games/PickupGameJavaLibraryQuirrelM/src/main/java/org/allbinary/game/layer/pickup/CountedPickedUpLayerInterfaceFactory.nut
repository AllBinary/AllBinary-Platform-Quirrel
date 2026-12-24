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

::CountedPickedUpLayerInterfaceFactory <- class(::PickedUpLayerInterfaceFactory) {
    static jclassname = "CountedPickedUpLayerInterfaceFactory";
    static jpackage = "org.allbinary.game.layer.pickup";
    static jinterfaces = " CountedPickedUpLayerInterfaceFactoryInterface ";
    static jclinitstate = [0, "CountedPickedUpLayerInterfaceFactory"];
    id = 0;

    function initFields_CountedPickedUpLayerInterfaceFactory() {
        ;
    }
    function staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY() {
        if (::CountedPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::CountedPickedUpLayerInterfaceFactory);
            if (!("CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY" in ::jstatic)) {
                ::jstatic["CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY"] <- null;
                ::jstatic["CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY"] <- ::CountedPickedUpLayerInterfaceFactory().jinit_CountedPickedUpLayerInterfaceFactory_3(::PickedUpLayerTypeFactory.getInstance_0().NONE, ::IconLayer.staticGet_NULL_ICON_LAYER(), ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0));
            }
        }
        return ::jstatic["CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY"];
    }
    function staticSet_NULL_COUNTED_PICKUP_LAYER_FACTORY(value) {
        if (::CountedPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::CountedPickedUpLayerInterfaceFactory);
        ::jstatic["CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CountedPickedUpLayerInterfaceFactory, ["NULL_COUNTED_PICKUP_LAYER_FACTORY"]);
    }
    

    function jinit_CountedPickedUpLayerInterfaceFactory_3(pickeUpLayerType, iconLayer, animationInterface) {
        if (::CountedPickedUpLayerInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::CountedPickedUpLayerInterfaceFactory);
        ::PickedUpLayerInterfaceFactory.jinit_PickedUpLayerInterfaceFactory_3.call(this, pickeUpLayerType, iconLayer, animationInterface);
        this.initFields_CountedPickedUpLayerInterfaceFactory();
        local list = ::CountedPickedUpLayerInterfaceFactoryPool.getInstance_0().getList_0();
        this.id = list.size_0();
        list.add_1(this);
        return this;
    }
    

    function getNextInstance_4(hashtable, x, y, z) {
        throw ::Exception().jinit_Exception_1(::CommonStrings.getInstance_0().NOT_IMPLEMENTED);
    }
    

    function getTotal_0() {
        return ::jint(-1);
    }
    

    function getId_0() {
        return this.id;
    }
}



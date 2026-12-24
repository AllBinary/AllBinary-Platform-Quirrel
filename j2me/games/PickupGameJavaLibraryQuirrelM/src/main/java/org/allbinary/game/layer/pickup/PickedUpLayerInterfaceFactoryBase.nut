/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::PickedUpLayerInterfaceFactoryBase <- class(::JObject) {
    static jclassname = "PickedUpLayerInterfaceFactoryBase";
    static jpackage = "org.allbinary.game.layer.pickup";
    static jinterfaces = " PickedUpLayerInterfaceFactoryInterface ";
    static jclinitstate = [0, "PickedUpLayerInterfaceFactoryBase"];

    function initFields_PickedUpLayerInterfaceFactoryBase() {
    }

    function jinit_PickedUpLayerInterfaceFactoryBase_0() {
        if (::PickedUpLayerInterfaceFactoryBase.jclinitstate[0] != 3) ::jclinit(::PickedUpLayerInterfaceFactoryBase);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PickedUpLayerInterfaceFactoryBase();
        return this;
    }
    function staticGet_NULL_PICKED_UP_LAYER_FACTORY_BASE() {
        if (::PickedUpLayerInterfaceFactoryBase.jclinitstate[0] != 3) {
            ::jclinit(::PickedUpLayerInterfaceFactoryBase);
            if (!("PickedUpLayerInterfaceFactoryBase.NULL_PICKED_UP_LAYER_FACTORY_BASE" in ::jstatic)) {
                ::jstatic["PickedUpLayerInterfaceFactoryBase.NULL_PICKED_UP_LAYER_FACTORY_BASE"] <- null;
                ::jstatic["PickedUpLayerInterfaceFactoryBase.NULL_PICKED_UP_LAYER_FACTORY_BASE"] <- ::PickedUpLayerInterfaceFactoryBase().jinit_PickedUpLayerInterfaceFactoryBase_0();
            }
        }
        return ::jstatic["PickedUpLayerInterfaceFactoryBase.NULL_PICKED_UP_LAYER_FACTORY_BASE"];
    }
    function staticSet_NULL_PICKED_UP_LAYER_FACTORY_BASE(value) {
        if (::PickedUpLayerInterfaceFactoryBase.jclinitstate[0] != 3) ::jclinit(::PickedUpLayerInterfaceFactoryBase);
        ::jstatic["PickedUpLayerInterfaceFactoryBase.NULL_PICKED_UP_LAYER_FACTORY_BASE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PickedUpLayerInterfaceFactoryBase, ["NULL_PICKED_UP_LAYER_FACTORY_BASE"]);
    }
    

    function getIconLayer_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getAnimationInterface_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getPickedUpLayerType_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



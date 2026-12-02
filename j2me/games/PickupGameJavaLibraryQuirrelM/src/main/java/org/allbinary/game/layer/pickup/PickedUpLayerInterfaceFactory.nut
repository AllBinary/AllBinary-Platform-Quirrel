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

::PickedUpLayerInterfaceFactory <- class(::PickedUpLayerInterfaceFactoryBase) {
    static jclassname = "PickedUpLayerInterfaceFactory";
    static jpackage = "org.allbinary.game.layer.pickup";
    static jinterfaces = " ";
    pickedUpLayerType = null;
    iconLayer = null;
    animationInterface = null;

    function initFields_PickedUpLayerInterfaceFactory() {
        ;
        ;
        ;
    }
    

    function jinit_PickedUpLayerInterfaceFactory_3(pickeUpLayerType, iconLayer, animationInterface) {
        ::PickedUpLayerInterfaceFactoryBase.jinit_PickedUpLayerInterfaceFactoryBase_0.call(this);
        this.initFields_PickedUpLayerInterfaceFactory();
        this.pickedUpLayerType = pickeUpLayerType;
        this.animationInterface = animationInterface;
        this.iconLayer = iconLayer;
        return this;
    }
    

    function getIconLayer_0() {
        return this.iconLayer;
    }
    

    function getAnimationInterface_0() {
        return this.animationInterface;
    }
    

    function getPickedUpLayerType_0() {
        return this.pickedUpLayerType;
    }
}



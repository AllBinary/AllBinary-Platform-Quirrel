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
// package org.allbinary.game.ag.layer.pickup

::FallingPickupLayer <- class(::PickupLayer) {
    static jclassname = "FallingPickupLayer";
    static jpackage = "org.allbinary.game.ag.layer.pickup";
    static jinterfaces = " TickableInterface ";

    function initFields_FallingPickupLayer() {
    }
    function staticGet_NAME() {
        if (!("FallingPickupLayer.NAME" in ::jstatic)) {
            ::jstatic["FallingPickupLayer.NAME"] <- null;
            ::jstatic["FallingPickupLayer.NAME"] <- "FallingPickupLayer";
        }
        return ::jstatic["FallingPickupLayer.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["FallingPickupLayer.NAME"] <- value;
        return value;
    };
    

    function jinit_FallingPickupLayer_1(remoteInfo) {
        ::PickupLayer.jinit_PickupLayer_7.call(this, ::FallingPickupLayer.staticGet_NAME(), remoteInfo, 0, ::CountedPickedUpLayerInterfaceFactory.staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY(), ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0), ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, 0, 0), ::ViewPosition.getInstanceD_0());
        this.initFields_FallingPickupLayer();
        return this;
    }
    

    function processTick_1(allBinaryLayerManager) {
        this.setPosition_3(this.x, (this.y + 1), this.z);
    }
    

    function implmentsTickableInterface_0() {
        return true;
    }
}



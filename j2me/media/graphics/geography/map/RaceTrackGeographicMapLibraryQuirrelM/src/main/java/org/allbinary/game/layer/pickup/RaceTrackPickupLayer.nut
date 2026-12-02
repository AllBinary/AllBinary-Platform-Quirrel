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

::RaceTrackPickupLayer <- class(::PickupLayer) {
    static jclassname = "RaceTrackPickupLayer";
    static jpackage = "org.allbinary.game.layer.pickup";
    static jinterfaces = " ";
    viewPositionEventHandler = null;

    function initFields_RaceTrackPickupLayer() {
        this.viewPositionEventHandler = ::ViewPositionEventHandler.getInstance_0();
    }
    function staticGet_NAME() {
        if (!("RaceTrackPickupLayer.NAME" in ::jstatic)) {
            ::jstatic["RaceTrackPickupLayer.NAME"] <- null;
            ::jstatic["RaceTrackPickupLayer.NAME"] <- "RaceTrackPickupLayer";
        }
        return ::jstatic["RaceTrackPickupLayer.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["RaceTrackPickupLayer.NAME"] <- value;
        return value;
    };
    

    function jinit_RaceTrackPickupLayer_0() {
        ::PickupLayer.jinit_PickupLayer_7.call(this, ::RaceTrackPickupLayer.staticGet_NAME(), ::RemoteInfo.staticGet_REMOTE_INFO(), 0, ::CountedPickedUpLayerInterfaceFactory.staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY(), ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0), ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, 0, 0), ::TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition_0());
        this.initFields_RaceTrackPickupLayer();
        return this;
    }
    

    function setTiledLayer_1(tiledLayer) {
        local viewPosition = this.getViewPosition_0();
        viewPosition.setTiledLayer_1(tiledLayer);
        this.viewPositionEventHandler.addListener_1(this);
    }
    

    function setDestroyed_1(destroyed) {
        ::PickupLayer.setDestroyed_1.call(this, destroyed);
        if (this.isDestroyed_0()) {
            this.viewPositionEventHandler.removeListener_1(this);
        }
    }
}



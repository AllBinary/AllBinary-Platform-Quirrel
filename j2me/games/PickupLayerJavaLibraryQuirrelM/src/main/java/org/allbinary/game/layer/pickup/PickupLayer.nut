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

::PickupLayer <- class(::MultiPlayerGameLayer) {
    static jclassname = "PickupLayer";
    static jpackage = "org.allbinary.game.layer.pickup";
    static jinterfaces = " PickedUpLayerInterface PickupableInterface ";
    pickedUpLayerInterfaceFactoryInterface = null;
    destroyed = false;
    animationInterface = null;

    function initFields_PickupLayer() {
        this.pickedUpLayerInterfaceFactoryInterface = ::CountedPickedUpLayerInterfaceFactory.staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY();
        this.destroyed = false;
        this.animationInterface = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
    }
    

    function jinit_PickupLayer_7(name, remoteInfo, total, pickedUpLayerInterfaceFactoryInterface, animationInterface, rectangle, viewPosition) {
        ::MultiPlayerGameLayer.jinit_MultiPlayerGameLayer_5.call(this, remoteInfo, ::BasicGroupFactory.getInstance_0().NONE_ARRAY, name, rectangle, viewPosition);
        this.initFields_PickupLayer();
        this.setCollidableInferface_1(::CollidableAlwaysPickupNeverCollideBehaviorFactory.getInstance_0().createBehavior_0());
        this.setLayerWidth_1(10);
        this.setLayerHeight_1(10);
        this.init_2(pickedUpLayerInterfaceFactoryInterface, animationInterface);
        return this;
    }
    

    function init_2(pickedUpLayerInterfaceFactoryInterface, animationInterface) {
        this.pickedUpLayerInterfaceFactoryInterface = pickedUpLayerInterfaceFactoryInterface;
        this.animationInterface = animationInterface;
        this.setDestroyed_1(false);
    }
    

    function initXYZ_3(x, y, z) {
        this.setPosition_3(x, y, z);
    }
    

    function paint_1(graphics) {
        local viewPosition = this.getViewPosition_0();
        local viewX = viewPosition.getX_0();
        local viewY = viewPosition.getY_0();
        this.animationInterface.paintXY_3(graphics, viewX, viewY);
    }
    

    function paintThreed_1(graphics) {
        local viewPosition = this.getViewPosition_0();
        local viewX = viewPosition.getX_0();
        local viewY = viewPosition.getY_0();
        this.animationInterface.paintThreedXYZ_4(graphics, viewX, viewY, 3);
    }
    

    function getPickedUpLayerInterfaceFactoryInterface_0() {
        return this.pickedUpLayerInterfaceFactoryInterface;
    }
    

    function setPickedUp_0() {
        this.setDestroyed_1(true);
    }
    

    function isDestroyed_0() {
        return this.destroyed;
    }
    

    function setDestroyed_1(destroyed) {
        this.destroyed = destroyed;
        if (this.isDestroyed_0()) {
            ::DestroyedLayerProcessor.getInstance_0().add_1(this);
        }
    }
    

    function damage_2(damage, damageType) {
    }
    

    function getDamage_1(damageType) {
        return 0;
    }
    

    function set_1(gl) {
        local openGLSurfaceChangedInterface = this.animationInterface;
        openGLSurfaceChangedInterface.set_1(gl);
    }
}



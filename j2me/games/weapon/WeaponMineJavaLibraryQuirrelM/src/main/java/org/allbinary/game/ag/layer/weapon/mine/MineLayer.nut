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

::MineLayer <- class(::SimpleWeaponLayer) {
    static jclassname = "MineLayer";
    static jpackage = "org.allbinary.game.ag.layer.weapon.mine";
    static jinterfaces = " ";
    viewPositionEventHandler = null;

    function initFields_MineLayer() {
        this.viewPositionEventHandler = ::ViewPositionEventHandler.getInstance_0();
    }
    function staticGet_NAME() {
        if (!("MineLayer.NAME" in ::jstatic)) {
            ::jstatic["MineLayer.NAME"] <- null;
            ::jstatic["MineLayer.NAME"] <- "MineLayer";
        }
        return ::jstatic["MineLayer.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["MineLayer.NAME"] <- value;
        return value;
    };
    

    function jinit_MineLayer_1(viewPosition) {
        ::SimpleWeaponLayer.jinit_SimpleWeaponLayer_8.call(this, ::MineLayer.staticGet_NAME(), ::RemoteInfo.staticGet_REMOTE_INFO(), ::jint(-1), ::NoMovementFactory.getInstance_0().getMovmentInstance_0(), ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(::MineWeaponResources.getInstance_0().RESOURCE).getInstance_1(0), ::SimpleWeaponLayer.createDestroyed_0(), ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, 10, 10), viewPosition);
        this.initFields_MineLayer();
        return this;
    }
    

    function initXYZ_3(x, y, z) {
        this.setPosition_3(::jint(x + 5), ::jint(y + 5), z);
        this.viewPositionEventHandler.addListener_1(this);
        ::SecondaryPlayerQueueFactory.getInstance_0().add_1(::DropWeaponSound.getInstance_0());
    }
    

    function damage_2(damage, damageType) {
        this.totalDamage = ::jint(this.getInitDamage_0() + 1);
    }
    

    function getDamage_1(damageType) {
        ::SimpleWeaponLayer.getDamage_1.call(this, damageType);
        return this.getInitDamage_0();
    }
    

    function setDestroyed_1(destroyed) {
        ::SimpleWeaponLayer.setDestroyed_1.call(this, destroyed);
        if (this.isDestroyed_0()) {
            this.viewPositionEventHandler.removeListener_1(this);
        }
    }
}



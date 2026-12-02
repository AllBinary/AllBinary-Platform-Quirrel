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
// package org.allbinary.game.layer.weapon

::SimpleWeaponLayer <- class(::WeaponLayer) {
    static jclassname = "SimpleWeaponLayer";
    static jpackage = "org.allbinary.game.layer.weapon";
    static jinterfaces = " ";

    function initFields_SimpleWeaponLayer() {
    }
    

    function createDestroyed_0() {
        return ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().getProcedural_1(::ExplosionResources.getInstance_0().THIRD_EXPLOSION_RESOURCE).getInstanceAnimation_1(::NullIndexedAnimationFactory.getFactoryInstance_0().getInstance_1(0));
    }
    

    function jinit_SimpleWeaponLayer_8(name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition) {
        ::WeaponLayer.jinit_WeaponLayer_8.call(this, name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition);
        this.initFields_SimpleWeaponLayer();
        this.setCollidableInferface_1(::CollidableWeaponBehavior().jinit_CollidableWeaponBehavior_1(true));
        return this;
    }
}



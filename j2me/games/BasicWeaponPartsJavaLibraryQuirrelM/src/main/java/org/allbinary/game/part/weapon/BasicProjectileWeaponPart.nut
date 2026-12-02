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
// package org.allbinary.game.part.weapon

::BasicProjectileWeaponPart <- class(::BasicWeaponPart) {
    static jclassname = "BasicProjectileWeaponPart";
    static jpackage = "org.allbinary.game.part.weapon";
    static jinterfaces = " ";
    weaponLayerCircularStaticPool = null;

    function initFields_BasicProjectileWeaponPart() {
        ;
    }
    

    function createBasicProjectileWeaponPart_2(animationInterface, weaponLayerCircularStaticPool) {
        return ::BasicProjectileWeaponPart().jinit_BasicProjectileWeaponPart_6(animationInterface, ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER(), weaponLayerCircularStaticPool, ::WeaponProperties.staticGet_NULL_WEAPON_PROPERTIES(), ::NoScoreable.getInstance_0(), ::RelativeRelationship.staticGet_NULL_RELATIVE_RELATIONSHIP());
    }
    

    function jinit_BasicProjectileWeaponPart_6(animationInterface, sourceLayerInterface, weaponLayerCircularStaticPool, weaponProperties, scoreableInterface, relativeRelationship) {
        ::BasicWeaponPart.jinit_BasicWeaponPart_5.call(this, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        this.initFields_BasicProjectileWeaponPart();
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool;
        return this;
    }
    

    function processScore_5(allbinaryLayerManager, angle, otherAngle, weaponProperties, scoreableInterface) {
        local weaponLayer = this.weaponLayerCircularStaticPool.getInstanceWeaponLayer_8(this.getOwnerLayerInterface_0(), this.relativeRelationship.getX_0(), this.relativeRelationship.getY_0(), this.relativeRelationship.getZ_0(), ::jint(angle), ::jint(otherAngle), weaponProperties, scoreableInterface);
        allbinaryLayerManager.append_1(weaponLayer);
    }
}



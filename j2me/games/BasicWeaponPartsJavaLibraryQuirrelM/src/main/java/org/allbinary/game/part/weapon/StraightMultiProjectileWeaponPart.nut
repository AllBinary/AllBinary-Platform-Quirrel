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

::StraightMultiProjectileWeaponPart <- class(::BasicWeaponPart) {
    static jclassname = "StraightMultiProjectileWeaponPart";
    static jpackage = "org.allbinary.game.part.weapon";
    static jinterfaces = " ";
    weaponLayerCircularStaticPool = null;
    total = 0;
    noDecimalTrigTable = null;

    function initFields_StraightMultiProjectileWeaponPart() {
        ;
        ;
        this.noDecimalTrigTable = ::NoDecimalTrigTable.getInstance_0();
    }
    

    function createStraightMultiProjectileWeaponPart_2(animationInterface, weaponLayerCircularStaticPool) {
        return ::StraightMultiProjectileWeaponPart().jinit_StraightMultiProjectileWeaponPart_7(animationInterface, ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER(), weaponLayerCircularStaticPool, 2, ::WeaponProperties.staticGet_NULL_WEAPON_PROPERTIES(), ::NoScoreable.getInstance_0(), ::RelativeRelationship.staticGet_NULL_RELATIVE_RELATIONSHIP());
    }
    

    function jinit_StraightMultiProjectileWeaponPart_7(animationInterface, sourceLayerInterface, weaponLayerCircularStaticPool, total, weaponProperties, scoreableInterface, relativeRelationship) {
        ::BasicWeaponPart.jinit_BasicWeaponPart_5.call(this, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        this.initFields_StraightMultiProjectileWeaponPart();
        this.total = total;
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool;
        return this;
    }
    

    function processScore_5(allbinaryLayerManager, angle, otherAngle, weaponProperties, scoreableInterface) {
        local sourceLayerInterface = this.getOwnerLayerInterface_0();
        local reducedWidth = ((::jint(sourceLayerInterface.getWidth_0() * 8) / 10));
        local halfWidth = ((reducedWidth >> (1 & 31)));
        local x = this.relativeRelationship.getX_0();
        local y = this.relativeRelationship.getY_0();
        local sine = 0;
        local beamX = 0;
        local cosine = 0;
        local beamY = 0;
        local weaponLayer = null;
        local increment = ::jint(reducedWidth / (::jint(this.total - 1)));
        local next = ::jint(-halfWidth);
        for (local index = 0; (index < this.total); index++) {
            sine = ((next * this.noDecimalTrigTable.sin_1(::jint(angle))));
            beamX = ::jint((::jldiv(sine, this.noDecimalTrigTable.SCALE)));
            cosine = ((next * this.noDecimalTrigTable.cos_1(::jint(angle))));
            beamY = ::jint(-::jint((::jldiv(cosine, this.noDecimalTrigTable.SCALE))));
            weaponLayer = this.weaponLayerCircularStaticPool.getInstanceWeaponLayer_8(sourceLayerInterface, ::jint(x + beamX), ::jint(y + beamY), 0, ::jint(angle), ::jint(otherAngle), weaponProperties, scoreableInterface);
            allbinaryLayerManager.append_1(weaponLayer);
            next = ::jint(next + increment);
        }
    }
}



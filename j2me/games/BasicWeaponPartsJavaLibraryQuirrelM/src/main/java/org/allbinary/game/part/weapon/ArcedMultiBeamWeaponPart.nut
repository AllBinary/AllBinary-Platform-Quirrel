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

::ArcedMultiBeamWeaponPart <- class(::BasicWeaponPart) {
    static jclassname = "ArcedMultiBeamWeaponPart";
    static jpackage = "org.allbinary.game.part.weapon";
    static jinterfaces = " ";
    weaponLayerCircularStaticPool = null;
    total = 0;
    TOTAL_ANGLE = 0;

    function initFields_ArcedMultiBeamWeaponPart() {
        ;
        ;
        this.TOTAL_ANGLE = ::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE);
    }
    

    function jinit_ArcedMultiBeamWeaponPart_7(animationInterface, sourceLayerInterface, weaponLayerCircularStaticPool, total, weaponProperties, scoreableInterface, relativeRelationship) {
        ::BasicWeaponPart.jinit_BasicWeaponPart_5.call(this, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        this.initFields_ArcedMultiBeamWeaponPart();
        this.total = total;
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool;
        return this;
    }
    

    function processScore_5(allbinaryLayerManager, angle, otherAngle, weaponProperties, scoreableInterface) {
        local increment = ::jshort((::jint((::jint(this.total - 1)) / this.TOTAL_ANGLE)));
        local minAngle = ::jshort((::jint(::jint(angle) - (((::jint(::jint(increment) * this.total)) >> (1 & 31))))));
        local next = 0;
        local weaponLayer = null;
        for (local index = 0; (index < this.total); index++) {
            weaponLayer = this.weaponLayerCircularStaticPool.getInstanceWeaponLayer_8(this.getOwnerLayerInterface_0(), this.relativeRelationship.getX_0(), this.relativeRelationship.getY_0(), 0, (::jint(minAngle + increment)), ::jint(otherAngle), weaponProperties, scoreableInterface);
            allbinaryLayerManager.append_1(weaponLayer);
            next = ::jint(next + ::jint(increment));
        }
    }
}



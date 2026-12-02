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
// package org.allbinary.game.layer.special

::CollidableDestroyableDamageableBehavior <- class(::CollidableBaseBehavior) {
    static jclassname = "CollidableDestroyableDamageableBehavior";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";
    damageUtil = null;

    function initFields_CollidableDestroyableDamageableBehavior() {
        this.damageUtil = ::DamageUtil.getInstance_0();
    }
    

    function jinit_CollidableDestroyableDamageableBehavior_1(collidable) {
        ::CollidableBaseBehavior.jinit_CollidableBaseBehavior_1.call(this, collidable);
        this.initFields_CollidableDestroyableDamageableBehavior();
        return this;
    }
    

    function isCollision_2(ownerLayer, collisionLayer) {
        if ((ownerLayer.getGroupInterface_0()[0] != collisionLayer.getGroupInterface_0()[0])) {
            return ::CollidableBaseBehavior.isCollision_2.call(this, ownerLayer, collisionLayer);
        }
        return false;
    }
    

    function collide_2(ownerLayer, collidableInterfaceCompositeInterface) {
        local ownerCollidableDestroyableDamageableLayer = ownerLayer;
        local collidableDestroyableDamageableLayer = collidableInterfaceCompositeInterface;
        ownerCollidableDestroyableDamageableLayer.damage_2(collidableDestroyableDamageableLayer.getDamage_1(0), 0);
    }
    

    function isCollisionInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        ::ForcedLogUtil.log_2("No Longer Used", this);
        return false;
    }
    

    function collideInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        ::ForcedLogUtil.log_2("No Longer Used", this);
    }
}



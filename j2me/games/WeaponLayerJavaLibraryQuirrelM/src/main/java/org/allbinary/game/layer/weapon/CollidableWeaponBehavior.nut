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

::CollidableWeaponBehavior <- class(::CollidableDestroyableDamageableBehavior) {
    static jclassname = "CollidableWeaponBehavior";
    static jpackage = "org.allbinary.game.layer.weapon";
    static jinterfaces = " ";
    static jclinitstate = [0, "CollidableWeaponBehavior"];
    collided = false;
    collisionHelper = null;

    function initFields_CollidableWeaponBehavior() {
        ;
        ;
    }
    function staticGet_NULL_COLLIDABLE_WEAPON_BEHAVIOR() {
        if (::CollidableWeaponBehavior.jclinitstate[0] != 3) {
            ::jclinit(::CollidableWeaponBehavior);
            if (!("CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR" in ::jstatic)) {
                ::jstatic["CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR"] <- null;
                ::jstatic["CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR"];
    }
    function staticSet_NULL_COLLIDABLE_WEAPON_BEHAVIOR(value) {
        if (::CollidableWeaponBehavior.jclinitstate[0] != 3) ::jclinit(::CollidableWeaponBehavior);
        ::jstatic["CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CollidableWeaponBehavior, ["NULL_COLLIDABLE_WEAPON_BEHAVIOR"]);
    }
    

    function getNullInstance_0() {
        if (::CollidableWeaponBehavior.jclinitstate[0] != 3) ::jclinit(::CollidableWeaponBehavior);
        if ((::CollidableWeaponBehavior.staticGet_NULL_COLLIDABLE_WEAPON_BEHAVIOR() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::CollidableWeaponBehavior.staticSet_NULL_COLLIDABLE_WEAPON_BEHAVIOR(::CollidableWeaponBehavior().jinit_CollidableWeaponBehavior_1(false));
        }
        return ::CollidableWeaponBehavior.staticGet_NULL_COLLIDABLE_WEAPON_BEHAVIOR();
    }
    

    function jinit_CollidableWeaponBehavior_1(collidable) {
        if (::CollidableWeaponBehavior.jclinitstate[0] != 3) ::jclinit(::CollidableWeaponBehavior);
        ::CollidableDestroyableDamageableBehavior.jinit_CollidableDestroyableDamageableBehavior_1.call(this, collidable);
        this.initFields_CollidableWeaponBehavior();
        this.setCollided_1(false);
        this.setCollidable_1(true);
        this.collisionHelper = ::CollidableHelperFactory.getInstance_0();
        return this;
    }
    

    function init_1(sourceLayerInterface) {
        this.setCollided_1(false);
        this.collisionHelper.setOwnerLayerInterface_1(sourceLayerInterface);
    }
    

    function isCollision_2(ownerLayer, collisionLayer) {
        if (this.collisionHelper.isCollidable_1(collisionLayer)) {
            if ((ownerLayer.getGroupInterface_0()[0] != collisionLayer.getGroupInterface_0()[0])) {
                return ::CollidableDestroyableDamageableBehavior.isCollision_2.call(this, ownerLayer, collisionLayer);
            }
        }
        return false;
    }
    

    function collide_2(ownerLayer, collisionLayer) {
        ::CollidableDestroyableDamageableBehavior.collide_2.call(this, ownerLayer, collisionLayer);
        this.collided = true;
    }
    

    function isCollisionInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        if (this.collisionHelper.isCollidable_1(collidableInterfaceCompositeInterface)) {
            local layerInterface = collidableInterfaceCompositeInterface;
            if ((ownerLayer.getGroupInterface_0()[0] != layerInterface.getGroupInterface_0()[0])) {
                if (this.layerCollisionUtil.isCollision_2(ownerLayer, layerInterface)) {
                    return true;
                }
            }
        }
        return false;
    }
    

    function collideInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        local ownerDamageableInterface = ownerLayer;
        local damageableInterface = collidableInterfaceCompositeInterface;
        this.damageUtil.process_2(ownerDamageableInterface, damageableInterface);
        this.collided = true;
    }
    

    function getCollisionTypeWith_1(layerInterface) {
        return ::CollisionTypeFactory.getInstance_0().COLLISION;
    }
    

    function isCollided_0() {
        return this.collided;
    }
    

    function setCollided_1(collided) {
        this.collided = collided;
    }
}



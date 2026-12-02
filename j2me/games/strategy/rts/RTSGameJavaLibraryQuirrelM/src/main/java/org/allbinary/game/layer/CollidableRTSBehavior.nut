/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer

::CollidableRTSBehavior <- class(::CollidableDestroyableDamageableBehavior) {
    static jclassname = "CollidableRTSBehavior";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";

    function initFields_CollidableRTSBehavior() {
    }
    

    function jinit_CollidableRTSBehavior_1(collidable) {
        ::CollidableDestroyableDamageableBehavior.jinit_CollidableDestroyableDamageableBehavior_1.call(this, collidable);
        this.initFields_CollidableRTSBehavior();
        return this;
    }
    

    function isCollision_2(ownerLayer, collidableInterfaceCompositeInterface) {
        local collisionTypeFactory = ::CollisionTypeFactory.getInstance_0();
        local collisionType = collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1(ownerLayer);
        if ((collisionType == collisionTypeFactory.PICKUP)) {
        } else if ((collisionType == collisionTypeFactory.COLLISION)) {
            return ::CollidableDestroyableDamageableBehavior.isCollision_2.call(this, ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            if (((((collidableInterfaceCompositeInterface.getX2_0() <= ownerLayer.getXP_0()) || (collidableInterfaceCompositeInterface.getY2_0() <= ownerLayer.getYP_0())) || (collidableInterfaceCompositeInterface.getYP_0() >= ownerLayer.getY2_0())) || (collidableInterfaceCompositeInterface.getXP_0() >= ownerLayer.getX2_0()))) {
                return false;
            } else {
                return true;
            }
        }
        return false;
    }
    

    function collide_2(ownerLayer, collidableInterfaceCompositeInterface) {
        local collisionTypeFactory = ::CollisionTypeFactory.getInstance_0();
        local collisionType = collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1(ownerLayer);
        if ((collisionType == collisionTypeFactory.PICKUP)) {
        } else if ((collisionType == collisionTypeFactory.COLLISION)) {
            ::CollidableDestroyableDamageableBehavior.collide_2.call(this, ownerLayer, collidableInterfaceCompositeInterface);
        } else {
            this.collideNone_2(ownerLayer, collidableInterfaceCompositeInterface);
        }
    }
    

    function collideNone_2(ownerLayer, collidableInterface) {
    }
}



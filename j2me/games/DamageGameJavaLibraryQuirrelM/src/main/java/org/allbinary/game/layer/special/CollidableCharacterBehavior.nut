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

::CollidableCharacterBehavior <- class(::CollidableDestroyableDamageableBehavior) {
    static jclassname = "CollidableCharacterBehavior";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";

    function initFields_CollidableCharacterBehavior() {
    }
    

    function jinit_CollidableCharacterBehavior_1(collidable) {
        ::CollidableDestroyableDamageableBehavior.jinit_CollidableDestroyableDamageableBehavior_1.call(this, collidable);
        this.initFields_CollidableCharacterBehavior();
        return this;
    }
    

    function collide_2(ownerLayer, collidableInterfaceCompositeInterface) {
        local collisionTypeFactory = ::CollisionTypeFactory.getInstance_0();
        local collisionType = collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1(ownerLayer);
        if ((collisionType == collisionTypeFactory.PICKUP)) {
            local collidableDestroyableDamageableLayer = ownerLayer;
            collidableDestroyableDamageableLayer.getPickupBehavior_0().doPickupLayer_1(collidableInterfaceCompositeInterface);
        } else {
            ::CollidableDestroyableDamageableBehavior.collide_2.call(this, ownerLayer, collidableInterfaceCompositeInterface);
        }
    }
    

    function collideInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        ::ForcedLogUtil.log_2(this.commonStrings.NOT_IMPLEMENTED, this);
    }
}



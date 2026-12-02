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
// package org.allbinary.game.collision

::CollidableAlwaysPickupNeverCollideBehavior <- class(::CollidableNeverCollideBehavior) {
    static jclassname = "CollidableAlwaysPickupNeverCollideBehavior";
    static jpackage = "org.allbinary.game.collision";
    static jinterfaces = " ";

    function initFields_CollidableAlwaysPickupNeverCollideBehavior() {
    }
    

    function jinit_CollidableAlwaysPickupNeverCollideBehavior_0() {
        ::CollidableNeverCollideBehavior.jinit_CollidableNeverCollideBehavior_1.call(this, true);
        this.initFields_CollidableAlwaysPickupNeverCollideBehavior();
        return this;
    }
    

    function getCollisionTypeWith_1(layerInterface) {
        return ::CollisionTypeFactory.getInstance_0().PICKUP;
    }
}



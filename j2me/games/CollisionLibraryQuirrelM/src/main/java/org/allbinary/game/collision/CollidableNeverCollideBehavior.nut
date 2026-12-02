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

::CollidableNeverCollideBehavior <- class(::CollidableBaseBehavior) {
    static jclassname = "CollidableNeverCollideBehavior";
    static jpackage = "org.allbinary.game.collision";
    static jinterfaces = " ";

    function initFields_CollidableNeverCollideBehavior() {
    }
    

    function jinit_CollidableNeverCollideBehavior_1(isCollidable) {
        ::CollidableBaseBehavior.jinit_CollidableBaseBehavior_1.call(this, isCollidable);
        this.initFields_CollidableNeverCollideBehavior();
        return this;
    }
    

    function isCollision_2(ownerLayer, allbinaryCollidableLayer) {
        return false;
    }
    

    function collide_2(ownerLayer, allbinaryCollidableLayer) {
    }
    

    function collideInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
    }
    

    function isCollisionInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        return false;
    }
}



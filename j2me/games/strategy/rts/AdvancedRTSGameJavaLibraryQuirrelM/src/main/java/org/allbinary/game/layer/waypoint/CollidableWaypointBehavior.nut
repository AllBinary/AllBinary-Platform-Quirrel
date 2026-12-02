/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.waypoint

::CollidableWaypointBehavior <- class(::CollidableRTSBehavior) {
    static jclassname = "CollidableWaypointBehavior";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";

    function initFields_CollidableWaypointBehavior() {
    }
    

    function jinit_CollidableWaypointBehavior_1(collidable) {
        ::CollidableRTSBehavior.jinit_CollidableRTSBehavior_1.call(this, collidable);
        this.initFields_CollidableWaypointBehavior();
        return this;
    }
    

    function isCollision_2(ownerLayer, collisionLayer) {
        return false;
    }
    

    function collide_2(ownerLayer, collisionLayer) {
    }
    

    function isCollisionInterface_2(ownerLayer, collidableInterface) {
        return false;
    }
    

    function collideInterface_2(ownerLayer, collidableInterface) {
    }
}



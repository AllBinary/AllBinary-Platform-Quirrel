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

::SourceCollisionHelper <- class(::CollisionHelper) {
    static jclassname = "SourceCollisionHelper";
    static jpackage = "org.allbinary.game.collision";
    static jinterfaces = " ";

    function initFields_SourceCollisionHelper() {
    }
    

    function jinit_SourceCollisionHelper_1(layerInterface) {
        ::CollisionHelper.jinit_CollisionHelper_1.call(this, layerInterface);
        this.initFields_SourceCollisionHelper();
        return this;
    }
    

    function isCollidable_1(layerInterface) {
        if ((this.sourceLayerInterface != layerInterface)) {
            return true;
        }
        return false;
    }
}



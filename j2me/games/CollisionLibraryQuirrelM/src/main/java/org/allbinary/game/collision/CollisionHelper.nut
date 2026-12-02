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

::CollisionHelper <- class(::JObject) {
    static jclassname = "CollisionHelper";
    static jpackage = "org.allbinary.game.collision";
    static jinterfaces = " ";
    sourceLayerInterface = null;

    function initFields_CollisionHelper() {
        ;
    }
    

    function jinit_CollisionHelper_1(sourceLayerInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CollisionHelper();
        this.sourceLayerInterface = sourceLayerInterface;
        return this;
    }
    

    function isCollidable_1(layerInterface) {
        return true;
    }
    

    function getOwnerLayerInterface_0() {
        return this.sourceLayerInterface;
    }
    

    function setOwnerLayerInterface_1(sourceLayerInterface) {
        this.sourceLayerInterface = sourceLayerInterface;
    }
}



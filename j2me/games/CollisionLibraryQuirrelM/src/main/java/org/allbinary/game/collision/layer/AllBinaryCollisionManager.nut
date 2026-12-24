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
// package org.allbinary.game.collision.layer

::AllBinaryCollisionManager <- class(::JObject) {
    static jclassname = "AllBinaryCollisionManager";
    static jpackage = "org.allbinary.game.collision.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "AllBinaryCollisionManager"];

    function initFields_AllBinaryCollisionManager() {
    }
    function staticGet_allBinaryCollisionManager() {
        if (::AllBinaryCollisionManager.jclinitstate[0] != 3) {
            ::jclinit(::AllBinaryCollisionManager);
            if (!("AllBinaryCollisionManager.allBinaryCollisionManager" in ::jstatic)) {
                ::jstatic["AllBinaryCollisionManager.allBinaryCollisionManager"] <- null;
                ::jstatic["AllBinaryCollisionManager.allBinaryCollisionManager"] <- ::AllBinaryCollisionManager().jinit_AllBinaryCollisionManager_0();
            }
        }
        return ::jstatic["AllBinaryCollisionManager.allBinaryCollisionManager"];
    }
    function staticSet_allBinaryCollisionManager(value) {
        if (::AllBinaryCollisionManager.jclinitstate[0] != 3) ::jclinit(::AllBinaryCollisionManager);
        ::jstatic["AllBinaryCollisionManager.allBinaryCollisionManager"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AllBinaryCollisionManager, ["allBinaryCollisionManager"]);
    }
    

    function jinit_AllBinaryCollisionManager_0() {
        if (::AllBinaryCollisionManager.jclinitstate[0] != 3) ::jclinit(::AllBinaryCollisionManager);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinaryCollisionManager();
        return this;
    }
    

    function getInstance_0() {
        return ::AllBinaryCollisionManager.staticGet_allBinaryCollisionManager();
    }
    

    function process_3(layerManager, collidableInterfaceCompositeInterface, startIndex) {
        local size = layerManager.getSize_0();
        for (local index = ::jint(startIndex + 1); (index < size); index++) {
            local collidableInterfaceCompositeInterface2 = layerManager.getLayerAt_1(index);
            this.collide_3(layerManager, collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2);
        }
    }
    

    function collide_3(layerManager, collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2) {
        local collidableBase2 = collidableInterfaceCompositeInterface2.getCollidableInferface_0();
        local collidableBase = collidableInterfaceCompositeInterface.getCollidableInferface_0();
        if (collidableBase2.isCollidable_1(collidableInterfaceCompositeInterface)) {
            if (collidableBase.isCollisionInterface_2(collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2)) {
                collidableBase.collideInterface_2(collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2);
                collidableBase2.collideInterface_2(collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface);
            }
        }
    }
}



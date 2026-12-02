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

::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer <- class(::LayerProcessor) {
    static jclassname = "OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer";
    static jpackage = "org.allbinary.game.collision";
    static jinterfaces = " ";

    function initFields_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer() {
    }
    

    function jinit_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_0() {
        ::LayerProcessor.jinit_LayerProcessor_1.call(this, ::OptimizedAllBinaryCollisionLayerManager().jinit_OptimizedAllBinaryCollisionLayerManager_0());
        this.initFields_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer();
        return this;
    }
    

    function processAt_3(allBinaryLayerManager, layerInterface, startIndex) {
        local collidableInterfaceCompositeInterface = layerInterface;
        local collidableBase = collidableInterfaceCompositeInterface.getCollidableInferface_0();
        if (collidableBase.isCollidable_1(collidableInterfaceCompositeInterface)) {
            local layerManager = this.getLayerManager_0();
            local size = layerManager.getSize_0();
            local collidableInterfaceCompositeInterface2 = null;
            local collidableBase2 = null;
            for (local index = ::jint(startIndex + 1); (index < size); index++) {
                collidableInterfaceCompositeInterface2 = layerManager.getLayerAt_1(index);
                collidableBase2 = collidableInterfaceCompositeInterface2.getCollidableInferface_0();
                if ((collidableBase2.isCollidable_1(collidableInterfaceCompositeInterface) && collidableBase.isCollision_2(collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2))) {
                    collidableBase.collide_2(collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2);
                    collidableBase2.collide_2(collidableInterfaceCompositeInterface2, collidableInterfaceCompositeInterface);
                }
            }
        }
    }
    

    function isProcessorLayer_1(layerInterface) {
        if (layerInterface.implmentsCollidableInterface_0()) {
            return true;
        } else {
            return false;
        }
    }
}



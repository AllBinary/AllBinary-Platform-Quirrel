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

::CollidableInterfaceLayerProcessor <- class(::LayerProcessor) {
    static jclassname = "CollidableInterfaceLayerProcessor";
    static jpackage = "org.allbinary.game.collision.layer";
    static jinterfaces = " ";

    function initFields_CollidableInterfaceLayerProcessor() {
    }
    

    function jinit_CollidableInterfaceLayerProcessor_0() {
        ::LayerProcessor.jinit_LayerProcessor_1.call(this, ::CollidableInterfaceLayerManager().jinit_CollidableInterfaceLayerManager_0());
        this.initFields_CollidableInterfaceLayerProcessor();
        return this;
    }
    

    function processAt_3(allBinaryLayerManager, layerInterface, index) {
        local collidableInterfaceCompositeInterface = layerInterface;
        if (collidableInterfaceCompositeInterface.getCollidableInferface_0().isCollidable_1(collidableInterfaceCompositeInterface)) {
            ::AllBinaryCollisionManager.getInstance_0().process_3(this.getLayerManager_0(), collidableInterfaceCompositeInterface, index);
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



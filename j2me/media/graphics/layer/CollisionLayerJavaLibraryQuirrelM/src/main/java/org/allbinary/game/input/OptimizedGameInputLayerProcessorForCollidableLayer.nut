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
// package org.allbinary.game.input

::OptimizedGameInputLayerProcessorForCollidableLayer <- class(::LayerProcessor) {
    static jclassname = "OptimizedGameInputLayerProcessorForCollidableLayer";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_OptimizedGameInputLayerProcessorForCollidableLayer() {
    }
    

    function jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0() {
        ::LayerProcessor.jinit_LayerProcessor_1.call(this, ::OptimizedGameInputLayerManager().jinit_OptimizedGameInputLayerManager_0());
        this.initFields_OptimizedGameInputLayerProcessorForCollidableLayer();
        return this;
    }
    

    function processAt_3(allBinaryLayerManager, layerInterface, index) {
        local gameInputInterface = layerInterface;
        gameInputInterface.processInput_1(allBinaryLayerManager);
    }
    

    function isProcessorLayer_1(layerInterface) {
        if (layerInterface.implmentsGameInputInterface_0()) {
            return true;
        } else {
            return false;
        }
    }
}



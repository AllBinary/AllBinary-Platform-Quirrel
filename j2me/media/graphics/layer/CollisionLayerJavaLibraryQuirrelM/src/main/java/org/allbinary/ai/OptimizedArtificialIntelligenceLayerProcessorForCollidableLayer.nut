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
// package org.allbinary.ai

::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer <- class(::LayerProcessor) {
    static jclassname = "OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer";
    static jpackage = "org.allbinary.ai";
    static jinterfaces = " ";

    function initFields_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer() {
    }
    

    function jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0() {
        ::LayerProcessor.jinit_LayerProcessor_1.call(this, ::OptimizedArtificialIntelligenceLayerManager().jinit_OptimizedArtificialIntelligenceLayerManager_0());
        this.initFields_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer();
        return this;
    }
    

    function processAt_3(allBinaryLayerManager, layerInterface, index) {
        local artificialIntelligenceCompositeInterface = layerInterface;
        artificialIntelligenceCompositeInterface.getArtificialIntelligenceInterface_0().processAI_1(allBinaryLayerManager);
    }
    

    function isProcessorLayer_1(layerInterface) {
        if (layerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
            return true;
        } else {
            return false;
        }
    }
}



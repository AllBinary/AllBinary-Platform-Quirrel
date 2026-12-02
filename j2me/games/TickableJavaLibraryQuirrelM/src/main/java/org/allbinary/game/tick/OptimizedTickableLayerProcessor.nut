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
// package org.allbinary.game.tick

::OptimizedTickableLayerProcessor <- class(::LayerProcessor) {
    static jclassname = "OptimizedTickableLayerProcessor";
    static jpackage = "org.allbinary.game.tick";
    static jinterfaces = " ";

    function initFields_OptimizedTickableLayerProcessor() {
    }
    

    function jinit_OptimizedTickableLayerProcessor_0() {
        ::LayerProcessor.jinit_LayerProcessor_1.call(this, ::OptimizedTickableLayerManager().jinit_OptimizedTickableLayerManager_0());
        this.initFields_OptimizedTickableLayerProcessor();
        return this;
    }
    

    function processAt_3(allBinaryLayerManager, layerInterface, index) {
        local tickableInterface = layerInterface;
        tickableInterface.processTick_1(allBinaryLayerManager);
    }
    

    function isProcessorLayer_1(layerInterface) {
        if (layerInterface.implmentsTickableInterface_0()) {
            return true;
        } else {
            return false;
        }
    }
}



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
// package org.allbinary.layer

::SingleLayerLayerProcessor <- class(::LayerProcessor) {
    static jclassname = "SingleLayerLayerProcessor";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " ";

    function initFields_SingleLayerLayerProcessor() {
    }
    

    function jinit_SingleLayerLayerProcessor_0() {
        ::LayerProcessor.jinit_LayerProcessor_1.call(this, ::SingleLayerLayerManager().jinit_SingleLayerLayerManager_0());
        this.initFields_SingleLayerLayerProcessor();
        return this;
    }
    

    function process_1(allBinaryLayerManager) {
        local layerManager = this.getLayerManager_0();
        this.processAt_3(allBinaryLayerManager, layerManager.getLayerAt_1(0), 0);
    }
}



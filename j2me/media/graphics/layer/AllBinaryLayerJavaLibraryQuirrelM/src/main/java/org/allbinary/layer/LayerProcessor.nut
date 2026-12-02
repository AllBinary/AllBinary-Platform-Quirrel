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

::LayerProcessor <- class(::JObject) {
    static jclassname = "LayerProcessor";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " LayerProcessorInterface ";
    commonStrings = null;
    layerManager = null;

    function initFields_LayerProcessor() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_LayerProcessor_1(layerManager) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerProcessor();
        this.layerManager = layerManager;
        return this;
    }
    

    function processAt_3(allBinaryLayerManager, layerInterface, index) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function isProcessorLayer_1(layerInterface) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function getLayerManager_0() {
        return this.layerManager;
    }
    

    function process_1(allBinaryLayerManager) {
        local layerManager = this.getLayerManager_0();
        local size = layerManager.getSize_0();
        for (local index = 0; (index < size); index++) {
            this.processAt_3(allBinaryLayerManager, layerManager.getLayerAt_1(index), index);
        }
    }
}



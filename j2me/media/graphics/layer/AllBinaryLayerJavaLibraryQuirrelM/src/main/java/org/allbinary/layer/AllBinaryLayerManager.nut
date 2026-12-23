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

::AllBinaryLayerManager <- class(::LayerManager) {
    static jclassname = "AllBinaryLayerManager";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " ";
    layerManagerEventHandler = null;
    createLayerManagerEvent = null;
    deleteLayerManagerEvent = null;
    basicLayerProcessorArray = null;

    function initFields_AllBinaryLayerManager() {
        this.layerManagerEventHandler = ::LayerManagerEventHandler.getInstance_0();
        this.createLayerManagerEvent = ::LayerManagerEvent().jinit_LayerManagerEvent_2(this, this.layerManagerEventHandler.CREATE);
        this.deleteLayerManagerEvent = ::LayerManagerEvent().jinit_LayerManagerEvent_2(this, this.layerManagerEventHandler.DELETE);
        this.basicLayerProcessorArray = ::jnewarray(0, null);
    }
    

    function jinit_AllBinaryLayerManager_0() {
        ::LayerManager.jinit_LayerManager_1.call(this, ::LayerManagerNoDebug.getInstance_0());
        this.initFields_AllBinaryLayerManager();
        return this;
    }
    

    function getLayerProcessorArray_0() {
        return this.basicLayerProcessorArray;
    }
    

    function setLayerProcessorArray_1(layerProcessorArray) {
        this.basicLayerProcessorArray = layerProcessorArray;
    }
    

    function log_0() {
        local size = this.basicLayerProcessorArray.len();
        for (local index = 0; (index < size); index++) {
            local layerProcessorInterface = this.basicLayerProcessorArray[index];
        }
    }
    

    function append_1(layerInterface) {
        if (!this.contains_1(layerInterface)) {
            this.appendProcessors_1(layerInterface);
            ::LayerManager.append_1.call(this, layerInterface);
        }
    }
    

    function appendAt_2(layerInterface, index) {
        if (!this.contains_1(layerInterface)) {
            this.appendProcessors_1(layerInterface);
            ::LayerManager.appendAt_2.call(this, layerInterface, index);
        }
    }
    

    function appendProcessors_1(layerInterface) {
        this.createLayerManagerEvent.setLayerInterface_1(layerInterface);
        this.layerManagerEventHandler.fireEvent_1(this.createLayerManagerEvent);
        local layerProcessorInterface = null;
        for (local index = this.basicLayerProcessorArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            if (layerProcessorInterface.isProcessorLayer_1(layerInterface)) {
                layerProcessorInterface.getLayerManager_0().append_1(layerInterface);
            }
        }
    }
    

    function remove_1(layerInterface) {
        this.deleteLayerManagerEvent.setLayerInterface_1(layerInterface);
        this.layerManagerEventHandler.fireDeleteEvent_1(this.deleteLayerManagerEvent);
        local layerProcessorInterface = null;
        for (local index = this.basicLayerProcessorArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            layerProcessorInterface.getLayerManager_0().remove_1(layerInterface);
        }
        ::LayerManager.remove_1.call(this, layerInterface);
    }
    

    function process_0() {
        local layerProcessorInterface = null;
        local size = this.basicLayerProcessorArray.len();
        for (local index = 0; (index < size); index++) {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            layerProcessorInterface.process_1(this);
        }
    }
    

    function cleanup_0() {
        local layerProcessorInterface = null;
        local size = this.basicLayerProcessorArray.len();
        for (local index = 0; (index < size); index++) {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            layerProcessorInterface.getLayerManager_0().cleanup_0();
        }
        ::LayerManager.cleanup_0.call(this);
    }
}



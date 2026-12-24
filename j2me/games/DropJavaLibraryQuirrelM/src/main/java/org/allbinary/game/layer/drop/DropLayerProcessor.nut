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
// package org.allbinary.game.layer.drop

::DropLayerProcessor <- class(::BasicLayerProcessor) {
    static jclassname = "DropLayerProcessor";
    static jpackage = "org.allbinary.game.layer.drop";
    static jinterfaces = " ";
    static jclinitstate = [0, "DropLayerProcessor"];

    function initFields_DropLayerProcessor() {
    }
    function staticGet_LAYER_PROCESSOR() {
        if (::DropLayerProcessor.jclinitstate[0] != 3) {
            ::jclinit(::DropLayerProcessor);
            if (!("DropLayerProcessor.LAYER_PROCESSOR" in ::jstatic)) {
                ::jstatic["DropLayerProcessor.LAYER_PROCESSOR"] <- null;
                ::jstatic["DropLayerProcessor.LAYER_PROCESSOR"] <- ::DropLayerProcessor().jinit_DropLayerProcessor_0();
            }
        }
        return ::jstatic["DropLayerProcessor.LAYER_PROCESSOR"];
    }
    function staticSet_LAYER_PROCESSOR(value) {
        if (::DropLayerProcessor.jclinitstate[0] != 3) ::jclinit(::DropLayerProcessor);
        ::jstatic["DropLayerProcessor.LAYER_PROCESSOR"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DropLayerProcessor, ["LAYER_PROCESSOR"]);
    }
    

    function jinit_DropLayerProcessor_0() {
        if (::DropLayerProcessor.jclinitstate[0] != 3) ::jclinit(::DropLayerProcessor);
        ::BasicLayerProcessor.jinit_BasicLayerProcessor_0.call(this);
        this.initFields_DropLayerProcessor();
        return this;
    }
    

    function getInstance_0() {
        return ::DropLayerProcessor.staticGet_LAYER_PROCESSOR();
    }
    

    function process_1(allBinaryLayerManager) {
        local list = this.getList_0();
        local size = list.size_0();
        local layerInterface = null;
        local dropLayerInterface = null;
        for (local index = 0; (index < size); index++) {
            layerInterface = list.objectArray[index];
            dropLayerInterface = layerInterface;
            layerInterface = dropLayerInterface.getDroppedLayer_0();
            allBinaryLayerManager.append_1(layerInterface);
        }
        list.clear_0();
    }
}



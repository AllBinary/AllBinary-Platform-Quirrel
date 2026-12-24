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
// package org.allbinary.game.combat.destroy

::DestroyedLayerProcessor <- class(::BasicLayerProcessor) {
    static jclassname = "DestroyedLayerProcessor";
    static jpackage = "org.allbinary.game.combat.destroy";
    static jinterfaces = " ";
    static jclinitstate = [0, "DestroyedLayerProcessor"];

    function initFields_DestroyedLayerProcessor() {
    }
    function staticGet_DESTROYED_LAYER_PROCESSOR() {
        if (::DestroyedLayerProcessor.jclinitstate[0] != 3) {
            ::jclinit(::DestroyedLayerProcessor);
            if (!("DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR" in ::jstatic)) {
                ::jstatic["DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR"] <- null;
                ::jstatic["DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR"] <- ::BasicLayerProcessor.staticGet_NULL_LAYER_PROCESSOR();
            }
        }
        return ::jstatic["DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR"];
    }
    function staticSet_DESTROYED_LAYER_PROCESSOR(value) {
        if (::DestroyedLayerProcessor.jclinitstate[0] != 3) ::jclinit(::DestroyedLayerProcessor);
        ::jstatic["DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DestroyedLayerProcessor, ["DESTROYED_LAYER_PROCESSOR"]);
    }
    

    function jinit_DestroyedLayerProcessor_0() {
        if (::DestroyedLayerProcessor.jclinitstate[0] != 3) ::jclinit(::DestroyedLayerProcessor);
        ::BasicLayerProcessor.jinit_BasicLayerProcessor_0.call(this);
        this.initFields_DestroyedLayerProcessor();
        return this;
    }
    

    function init_0() {
        if (::DestroyedLayerProcessor.jclinitstate[0] != 3) ::jclinit(::DestroyedLayerProcessor);
        ::DestroyedLayerProcessor.staticSet_DESTROYED_LAYER_PROCESSOR(::DestroyedLayerProcessor().jinit_DestroyedLayerProcessor_0());
    }
    

    function getInstance_0() {
        return ::DestroyedLayerProcessor.staticGet_DESTROYED_LAYER_PROCESSOR();
    }
    

    function process_1(allBinaryLayerManager) {
        local list = this.getList_0();
        local size = list.size_0();
        local destroyedEventHandler = ::DestroyedEventHandler.getInstance_0();
        local destroyEventCircularStaticPool = ::DestroyEventCircularStaticPool.getInstance_0();
        local destroyedEvent = null;
        local layerInterface = null;
        for (local index = 0; (index < size); index++) {
            local layerInterfaceCanBeNull = list.objectArray[index];
            if ((layerInterfaceCanBeNull != null)) {
                layerInterface = layerInterfaceCanBeNull;
                allBinaryLayerManager.remove_1(layerInterface);
                destroyedEvent = destroyEventCircularStaticPool.getInstanceForLayer_1(layerInterface);
                destroyedEventHandler.fireEvent_1(destroyedEvent);
                layerInterface.release_0();
            } else {
                local commonStrings = ::CommonStrings.getInstance_0();
            }
        }
        list.clear_0();
    }
}



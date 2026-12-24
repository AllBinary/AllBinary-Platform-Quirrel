/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer

::NullRTSLayer <- class(::NullPathFindingLayer) {
    static jclassname = "NullRTSLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " RTSPlayerLayerInterface ";
    static jclinitstate = [0, "NullRTSLayer"];

    function initFields_NullRTSLayer() {
    }

    function jinit_NullRTSLayer_0() {
        if (::NullRTSLayer.jclinitstate[0] != 3) ::jclinit(::NullRTSLayer);
        ::NullPathFindingLayer.jinit_NullPathFindingLayer_0.call(this);
        this.initFields_NullRTSLayer();
        return this;
    }
    function staticGet_NULL_RTS_LAYER() {
        if (::NullRTSLayer.jclinitstate[0] != 3) {
            ::jclinit(::NullRTSLayer);
            if (!("NullRTSLayer.NULL_RTS_LAYER" in ::jstatic)) {
                ::jstatic["NullRTSLayer.NULL_RTS_LAYER"] <- null;
                ::jstatic["NullRTSLayer.NULL_RTS_LAYER"] <- ::NullRTSLayer().jinit_NullRTSLayer_0();
            }
        }
        return ::jstatic["NullRTSLayer.NULL_RTS_LAYER"];
    }
    function staticSet_NULL_RTS_LAYER(value) {
        if (::NullRTSLayer.jclinitstate[0] != 3) ::jclinit(::NullRTSLayer);
        ::jstatic["NullRTSLayer.NULL_RTS_LAYER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullRTSLayer, ["NULL_RTS_LAYER"]);
    }
    

    function getName_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function processInput_1(layerManager) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function initInputProcessors_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getGameNotificationHud_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCurrentScrollSelectionForm_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setCurrentScrollSelectionForm_1(currentScrollSelectionForm) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getBuildingScrollSelectionForm_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getPlayerGameInput_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function onEvent_1(eventObject) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function onDestroyed_1(destroyedEvent) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function processTick_1(allBinaryLayerManager) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCapital_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getRTSFormInput_0() {
        return ::NullRTSFormInputFactory.getInstance_0();
    }
    

    function add_1(sound) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getPlayerOwnedRTSLayers_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function implmentsArtificialIntelligenceCompositeInterface_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



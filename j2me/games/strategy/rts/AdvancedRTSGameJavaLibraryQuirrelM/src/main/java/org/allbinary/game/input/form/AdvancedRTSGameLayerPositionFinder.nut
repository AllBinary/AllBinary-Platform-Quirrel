/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.input.form

::AdvancedRTSGameLayerPositionFinder <- class(::JObject) {
    static jclassname = "AdvancedRTSGameLayerPositionFinder";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " LayerPositionFinderInterface ";
    static jclinitstate = [0, "AdvancedRTSGameLayerPositionFinder"];

    function initFields_AdvancedRTSGameLayerPositionFinder() {
    }
    function staticGet_instance() {
        if (::AdvancedRTSGameLayerPositionFinder.jclinitstate[0] != 3) {
            ::jclinit(::AdvancedRTSGameLayerPositionFinder);
            if (!("AdvancedRTSGameLayerPositionFinder.instance" in ::jstatic)) {
                ::jstatic["AdvancedRTSGameLayerPositionFinder.instance"] <- null;
                ::jstatic["AdvancedRTSGameLayerPositionFinder.instance"] <- ::AdvancedRTSGameLayerPositionFinder().jinit_AdvancedRTSGameLayerPositionFinder_0();
            }
        }
        return ::jstatic["AdvancedRTSGameLayerPositionFinder.instance"];
    }
    function staticSet_instance(value) {
        if (::AdvancedRTSGameLayerPositionFinder.jclinitstate[0] != 3) ::jclinit(::AdvancedRTSGameLayerPositionFinder);
        ::jstatic["AdvancedRTSGameLayerPositionFinder.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AdvancedRTSGameLayerPositionFinder, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AdvancedRTSGameLayerPositionFinder.staticGet_instance();
    }
    

    function jinit_AdvancedRTSGameLayerPositionFinder_0() {
        if (::AdvancedRTSGameLayerPositionFinder.jclinitstate[0] != 3) ::jclinit(::AdvancedRTSGameLayerPositionFinder);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvancedRTSGameLayerPositionFinder();
        return this;
    }
    

    function getLayerInterface_1(geographicMapCellPosition) {
        local layerInterface = ::DropCellPositionHistory.getInstance_0().getLayerInterface_1(geographicMapCellPosition);
        if ((layerInterface == ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER())) {
            layerInterface = ::WaypointCellPositionHistory.getInstance_0().getLayerInterface_1(geographicMapCellPosition);
        }
        return layerInterface;
    }
}



/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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

::NullRTSGameLayerPositionFinder <- class(::JObject) {
    static jclassname = "NullRTSGameLayerPositionFinder";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " LayerPositionFinderInterface ";
    static jclinitstate = [0, "NullRTSGameLayerPositionFinder"];

    function initFields_NullRTSGameLayerPositionFinder() {
    }
    function staticGet_instance() {
        if (::NullRTSGameLayerPositionFinder.jclinitstate[0] != 3) {
            ::jclinit(::NullRTSGameLayerPositionFinder);
            if (!("NullRTSGameLayerPositionFinder.instance" in ::jstatic)) {
                ::jstatic["NullRTSGameLayerPositionFinder.instance"] <- null;
                ::jstatic["NullRTSGameLayerPositionFinder.instance"] <- ::NullRTSGameLayerPositionFinder().jinit_NullRTSGameLayerPositionFinder_0();
            }
        }
        return ::jstatic["NullRTSGameLayerPositionFinder.instance"];
    }
    function staticSet_instance(value) {
        if (::NullRTSGameLayerPositionFinder.jclinitstate[0] != 3) ::jclinit(::NullRTSGameLayerPositionFinder);
        ::jstatic["NullRTSGameLayerPositionFinder.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullRTSGameLayerPositionFinder, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NullRTSGameLayerPositionFinder.staticGet_instance();
    }
    

    function jinit_NullRTSGameLayerPositionFinder_0() {
        if (::NullRTSGameLayerPositionFinder.jclinitstate[0] != 3) ::jclinit(::NullRTSGameLayerPositionFinder);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullRTSGameLayerPositionFinder();
        return this;
    }
    

    function getLayerInterface_1(geographicMapCellPosition) {
        local layerInterface = ::DropCellPositionHistory.getInstance_0().getLayerInterface_1(geographicMapCellPosition);
        return layerInterface;
    }
}



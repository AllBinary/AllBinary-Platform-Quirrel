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
// package org.allbinary.game.input

::RTSGameLayerPositionFinder <- class(::JObject) {
    static jclassname = "RTSGameLayerPositionFinder";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " LayerPositionFinderInterface ";
    static jclinitstate = [0, "RTSGameLayerPositionFinder"];

    function initFields_RTSGameLayerPositionFinder() {
    }
    function staticGet_instance() {
        if (::RTSGameLayerPositionFinder.jclinitstate[0] != 3) {
            ::jclinit(::RTSGameLayerPositionFinder);
            if (!("RTSGameLayerPositionFinder.instance" in ::jstatic)) {
                ::jstatic["RTSGameLayerPositionFinder.instance"] <- null;
                ::jstatic["RTSGameLayerPositionFinder.instance"] <- ::RTSGameLayerPositionFinder().jinit_RTSGameLayerPositionFinder_0();
            }
        }
        return ::jstatic["RTSGameLayerPositionFinder.instance"];
    }
    function staticSet_instance(value) {
        if (::RTSGameLayerPositionFinder.jclinitstate[0] != 3) ::jclinit(::RTSGameLayerPositionFinder);
        ::jstatic["RTSGameLayerPositionFinder.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RTSGameLayerPositionFinder, ["instance"]);
    }
    

    function getInstance_0() {
        return ::RTSGameLayerPositionFinder.staticGet_instance();
    }
    

    function jinit_RTSGameLayerPositionFinder_0() {
        if (::RTSGameLayerPositionFinder.jclinitstate[0] != 3) ::jclinit(::RTSGameLayerPositionFinder);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RTSGameLayerPositionFinder();
        return this;
    }
    

    function getLayerInterface_1(geographicMapCellPosition) {
        return ::DropCellPositionHistory.getInstance_0().getLayerInterface_1(geographicMapCellPosition);
    }
}



/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer.waypoint

::WaypointBase <- class(::JObject) {
    static jclassname = "WaypointBase";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " EventListenerInterface ";
    static jclinitstate = [0, "WaypointBase"];
    connectedWaypointList = null;
    sound = null;
    allBinaryGameLayerManagerP = null;

    function initFields_WaypointBase() {
        this.connectedWaypointList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        this.allBinaryGameLayerManagerP = ::AllBinaryGameLayerManager.getNullInstance_0();
    }
    function staticGet_NULL_WAYPOINT_BASE() {
        if (::WaypointBase.jclinitstate[0] != 3) {
            ::jclinit(::WaypointBase);
            if (!("WaypointBase.NULL_WAYPOINT_BASE" in ::jstatic)) {
                ::jstatic["WaypointBase.NULL_WAYPOINT_BASE"] <- null;
                ::jstatic["WaypointBase.NULL_WAYPOINT_BASE"] <- ::WaypointBase().jinit_WaypointBase_1(::NoSound.getInstance_0());
            }
        }
        return ::jstatic["WaypointBase.NULL_WAYPOINT_BASE"];
    }
    function staticSet_NULL_WAYPOINT_BASE(value) {
        if (::WaypointBase.jclinitstate[0] != 3) ::jclinit(::WaypointBase);
        ::jstatic["WaypointBase.NULL_WAYPOINT_BASE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WaypointBase, ["NULL_WAYPOINT_BASE"]);
    }
    

    function jinit_WaypointBase_1(sound) {
        if (::WaypointBase.jclinitstate[0] != 3) ::jclinit(::WaypointBase);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WaypointBase();
        this.sound = sound;
        return this;
    }
    

    function getSound_0() {
        return this.sound;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
    }
    

    function getConnectedWaypointList_0() {
        return this.connectedWaypointList;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function getPathFindingInfo_1(geographicMapCellPosition) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getPathsList_3(geographicMapCellPosition, pathFindingInfo, multipassState) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getPathsListRunnable_1(geographicMapCellPosition) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getPathsListFromCacheOnly_1(geographicMapCellPosition) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function visit_1(unitLayer) {
    }
    

    function reset_0() {
    }
    

    function getType_0() {
        return 0;
    }
}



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

::WaypointLogHelper <- class(::JObject) {
    static jclassname = "WaypointLogHelper";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    static jclinitstate = [0, "WaypointLogHelper"];

    function initFields_WaypointLogHelper() {
    }

    function jinit_WaypointLogHelper_0() {
        if (::WaypointLogHelper.jclinitstate[0] != 3) ::jclinit(::WaypointLogHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WaypointLogHelper();
        return this;
    }
    function staticGet_instance() {
        if (::WaypointLogHelper.jclinitstate[0] != 3) {
            ::jclinit(::WaypointLogHelper);
            if (!("WaypointLogHelper.instance" in ::jstatic)) {
                ::jstatic["WaypointLogHelper.instance"] <- null;
                ::jstatic["WaypointLogHelper.instance"] <- ::WaypointLogHelper().jinit_WaypointLogHelper_0();
            }
        }
        return ::jstatic["WaypointLogHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::WaypointLogHelper.jclinitstate[0] != 3) ::jclinit(::WaypointLogHelper);
        ::jstatic["WaypointLogHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WaypointLogHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::WaypointLogHelper.staticGet_instance();
    }
    

    function onWaypointEvent_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
    }
    

    function addWaypointFromBuilding_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
    }
    

    function addWaypointFromBuildingList_3(associatedAdvancedRTSGameLayer, advancedRTSGameLayer, list) {
    }
    

    function insertWaypoint_4(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName) {
    }
    

    function insertWaypointList_5(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName, list) {
    }
    

    function setRandomGeographicMapCellHistoryList_2(associatedAdvancedRTSGameLayer, pathsList) {
    }
    

    function moveAwayFromBuilding_1(associatedAdvancedRTSGameLayer) {
    }
    

    function needToMove_2(associatedAdvancedRTSGameLayer, unitWaypointBehavior) {
    }
    

    function setRandomGeographicMapCellHistory_1(associatedAdvancedRTSGameLayer) {
    }
    

    function setCurrentPathGeographicMapCellPosition_3(associatedAdvancedRTSGameLayer, existingCurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition) {
    }
    

    function setNextUnvisitedPathGeographicMapCellPosition_3(associatedAdvancedRTSGameLayer, existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition) {
    }
}



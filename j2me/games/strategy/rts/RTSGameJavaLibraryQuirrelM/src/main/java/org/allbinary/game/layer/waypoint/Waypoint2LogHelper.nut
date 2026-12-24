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

::Waypoint2LogHelper <- class(::JObject) {
    static jclassname = "Waypoint2LogHelper";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    static jclinitstate = [0, "Waypoint2LogHelper"];

    function initFields_Waypoint2LogHelper() {
    }

    function jinit_Waypoint2LogHelper_0() {
        if (::Waypoint2LogHelper.jclinitstate[0] != 3) ::jclinit(::Waypoint2LogHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Waypoint2LogHelper();
        return this;
    }
    function staticGet_instance() {
        if (::Waypoint2LogHelper.jclinitstate[0] != 3) {
            ::jclinit(::Waypoint2LogHelper);
            if (!("Waypoint2LogHelper.instance" in ::jstatic)) {
                ::jstatic["Waypoint2LogHelper.instance"] <- null;
                ::jstatic["Waypoint2LogHelper.instance"] <- ::Waypoint2LogHelper().jinit_Waypoint2LogHelper_0();
            }
        }
        return ::jstatic["Waypoint2LogHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::Waypoint2LogHelper.jclinitstate[0] != 3) ::jclinit(::Waypoint2LogHelper);
        ::jstatic["Waypoint2LogHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Waypoint2LogHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::Waypoint2LogHelper.staticGet_instance();
    }
    

    function initRange_3(associatedAdvancedRTSGameLayer, closeRange, sensorRange) {
    }
    

    function processPossibleTarget_6(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed) {
    }
    

    function processSetTarget_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance) {
    }
    

    function processPossibleTargetCloser_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance) {
    }
    

    function setTarget_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance) {
    }
    

    function setTargetPath_1(associatedAdvancedRTSGameLayer) {
    }
    

    function setTargetPathIgnoreNewPath_2(associatedAdvancedRTSGameLayer, unitWaypointBehavior2) {
    }
    

    function processWaypoint_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, targetLayer, size) {
    }
    

    function processWaypointTracked_2(associatedAdvancedRTSGameLayer, unitWaypointBehavior2) {
    }
    

    function processWaypointTrackedVisit_2(associatedAdvancedRTSGameLayer, geographicMapCellPosition) {
    }
    

    function processWaypointTrackedWithoutProgress_2(associatedAdvancedRTSGameLayer, reason) {
    }
    

    function wander_1(associatedAdvancedRTSGameLayer) {
    }
    

    function targetDestroyed_1(associatedAdvancedRTSGameLayer) {
    }
    

    function processTargeting_3(associatedAdvancedRTSGameLayer, dx, dy) {
    }
    

    function processTargetingNonWayPoint_3(associatedAdvancedRTSGameLayer, dx, dy) {
    }
    

    function removeWaypoint_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason) {
    }
    

    function removeWaypointList_3(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list) {
    }
    

    function removeWaypointClear_1(associatedAdvancedRTSGameLayer) {
    }
    

    function clearTarget_1(associatedAdvancedRTSGameLayer) {
    }
    

    function addWaypointFromUser_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
    }
    

    function targetMovedSoRetarget_1(associatedAdvancedRTSGameLayer) {
    }
}



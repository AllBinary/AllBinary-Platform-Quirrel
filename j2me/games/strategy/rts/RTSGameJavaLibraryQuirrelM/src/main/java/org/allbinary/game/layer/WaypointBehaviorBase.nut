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
// package org.allbinary.game.layer

::WaypointBehaviorBase <- class(::JObject) {
    static jclassname = "WaypointBehaviorBase";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " TickableInterface ";
    ownedWaypointList = null;
    waypointOverridesAttacking = false;
    waypoint = null;
    steeringVisitorList = null;

    function initFields_WaypointBehaviorBase() {
        ;
        this.waypointOverridesAttacking = true;
        this.waypoint = ::WaypointBase.staticGet_NULL_WAYPOINT_BASE();
        this.steeringVisitorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_WaypointBehaviorBase_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WaypointBehaviorBase();
        this.ownedWaypointList = ::BasicArrayListS().jinit_BasicArrayListS_1(1);
        return this;
    }
    

    function getName_0() {
        return ::jcall(::jgetclass(this), "getName_0");
    }
    

    function isRunning_0() {
        return false;
    }
    

    function processTick_1(allBinaryLayerManager) {
    }
    

    function getOwnedWaypointList_0() {
        return this.ownedWaypointList;
    }
    

    function getWaypoint_0() {
        return this.waypoint;
    }
    

    function setWaypoint_1(waypoint) {
        this.waypoint = waypoint;
    }
    

    function getSteeringVisitorList_0() {
        return this.steeringVisitorList;
    }
    

    function getMovementLogicAsString_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isWaypointListEmptyOrOnlyTargets_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isInSensorRange_2(layerInterface, targetDistance) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCurrentTargetLayerInterface_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCurrentTargetingStateString_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isTrackingWaypoint_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCurrentPathGeographicMapCellPosition_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCurrentGeographicMapCellHistory_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isWaypointOverridesAttacking_0() {
        return this.waypointOverridesAttacking;
    }
    

    function getNextUnvisitedPathGeographicMapCellPosition_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function needToMove_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setWaypointPathsList_1(waypointPathsList) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getWaypointPathsList_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setTarget_1(layerInterface) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setTargetWithDistance_2(layerInterface, anotherTargetDistance) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function clearTarget_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function updatePathOnTargetMove_1(reason) {
    }
}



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

::Waypoint2SelectedLogHelper <- class(::Waypoint2LogHelper) {
    static jclassname = "Waypoint2SelectedLogHelper";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    static jclinitstate = [0, "Waypoint2SelectedLogHelper"];
    logUtil = null;
    commonSeps = null;
    positionStrings = null;
    stringUtil = null;
    ENEMY_POSSIBLE_TARGET = null;
    CLOSE_RANGE = null;
    SENSOR_RANGE = null;
    ONLY_TARGETS = null;
    SHORTER_THAN_CURRENT_TARGET_DISTANCE = null;
    CURRENT_TARGET_DESTROYED = null;
    CURRENT_TARGET_NOT_AVAILABLE = null;
    PROCESS_POSSIBLE_TARGET = null;

    function initFields_Waypoint2SelectedLogHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.positionStrings = ::PositionStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.ENEMY_POSSIBLE_TARGET = " Enemy Possible Target: ";
        this.CLOSE_RANGE = "closeRange: ";
        this.SENSOR_RANGE = " sensorRange: ";
        this.ONLY_TARGETS = " Only Targets: ";
        this.SHORTER_THAN_CURRENT_TARGET_DISTANCE = " isShorterThanCurrentTargetDistance: ";
        this.CURRENT_TARGET_DESTROYED = " isCurrentTargetDestroyed: ";
        this.CURRENT_TARGET_NOT_AVAILABLE = " isCurrentTargetNotAvailable: ";
        this.PROCESS_POSSIBLE_TARGET = "selected: processPossibleTarget1";
    }

    function jinit_Waypoint2SelectedLogHelper_0() {
        if (::Waypoint2SelectedLogHelper.jclinitstate[0] != 3) ::jclinit(::Waypoint2SelectedLogHelper);
        ::Waypoint2LogHelper.jinit_Waypoint2LogHelper_0.call(this);
        this.initFields_Waypoint2SelectedLogHelper();
        return this;
    }
    function staticGet_instanceC() {
        if (::Waypoint2SelectedLogHelper.jclinitstate[0] != 3) {
            ::jclinit(::Waypoint2SelectedLogHelper);
            if (!("Waypoint2SelectedLogHelper.instanceC" in ::jstatic)) {
                ::jstatic["Waypoint2SelectedLogHelper.instanceC"] <- null;
                ::jstatic["Waypoint2SelectedLogHelper.instanceC"] <- ::Waypoint2SelectedLogHelper().jinit_Waypoint2SelectedLogHelper_0();
            }
        }
        return ::jstatic["Waypoint2SelectedLogHelper.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::Waypoint2SelectedLogHelper.jclinitstate[0] != 3) ::jclinit(::Waypoint2SelectedLogHelper);
        ::jstatic["Waypoint2SelectedLogHelper.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Waypoint2SelectedLogHelper, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::Waypoint2SelectedLogHelper.staticGet_instanceC();
    }
    

    function initRange_3(associatedAdvancedRTSGameLayer, closeRange, sensorRange) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(this.CLOSE_RANGE);
        stringBuffer.appendint_1(closeRange);
        stringBuffer.append_1(this.SENSOR_RANGE);
        stringBuffer.appendint_1(sensorRange);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: initRange");
    }
    

    function processPossibleTarget_6(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed) {
        if ((waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets_0() && waypointBehaviorBase.isInSensorRange_2(layerInterface, anotherTargetDistance))) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
            stringBuffer.append_1(this.ONLY_TARGETS);
            stringBuffer.appendboolean_1(waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets_0());
            stringBuffer.append_1(this.SHORTER_THAN_CURRENT_TARGET_DISTANCE);
            stringBuffer.appendboolean_1(isShorterThanCurrentTargetDistance);
            stringBuffer.append_1(this.CURRENT_TARGET_DESTROYED);
            stringBuffer.appendboolean_1(isCurrentTargetDestroyed);
            stringBuffer.append_1(this.CURRENT_TARGET_NOT_AVAILABLE);
            stringBuffer.appendboolean_1(((waypointBehaviorBase.getCurrentTargetLayerInterface_0() == null)));
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.PROCESS_POSSIBLE_TARGET);
        }
    }
    

    function processSetTarget_4(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(waypointBehaviorBase.getCurrentTargetingStateString_0());
        stringBuffer.append_1(this.ENEMY_POSSIBLE_TARGET);
        stringBuffer.append_1(::jcall(layerInterface, "getName_0"));
        stringBuffer.append_1(" anotherTargetDistance: ");
        stringBuffer.appendint_1(anotherTargetDistance);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: processPossibleTarget2");
    }
    

    function processPossibleTargetCloser_4(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(waypointBehaviorBase.getCurrentTargetingStateString_0());
        stringBuffer.append_1(this.ENEMY_POSSIBLE_TARGET);
        stringBuffer.append_1(::jcall(layerInterface, "getName_0"));
        stringBuffer.append_1(" anotherTargetDistance: ");
        stringBuffer.appendint_1(anotherTargetDistance);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: processPossibleTarget3");
    }
    

    function setTarget_4(associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(::jcall(waypointBehaviorBase, "getName_0"));
        stringBuffer.append_1(" targeting: ");
        stringBuffer.append_1(::jcall(layerInterface, "getName_0"));
        stringBuffer.append_1(" at: ");
        stringBuffer.appendint_1(anotherTargetDistance);
        stringBuffer.append_1(" instead of: ");
        stringBuffer.append_1(waypointBehaviorBase.getCurrentTargetingStateString_0());
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: setTarget");
    }
    

    function setTargetPath_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3("Target Destroyed", this, "selected: setTargetPath");
    }
    

    function setTargetPathIgnoreNewPath_2(associatedAdvancedRTSGameLayer, waypointBehaviorBase) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(" Set Path To Target: ");
        stringBuffer.append_1(::jcall(waypointBehaviorBase.getCurrentTargetLayerInterface_0(), "getName_0"));
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", waypointBehaviorBase.getCurrentTargetLayerInterface_0()));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: setTargetPath");
    }
    

    function processWaypoint_4(associatedAdvancedRTSGameLayer, waypointBehaviorBase, targetLayer, size) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(" Size: ");
        stringBuffer.appendint_1(size);
        stringBuffer.append_1(" Waypoint: ");
        stringBuffer.append_1(::jcall(targetLayer, "getName_0"));
        stringBuffer.append_1(" Target: ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", waypointBehaviorBase.getCurrentTargetLayerInterface_0()));
        stringBuffer.append_1(" isTrackingWaypoint: ");
        stringBuffer.appendboolean_1(waypointBehaviorBase.isTrackingWaypoint_0());
        stringBuffer.append_1(" WaypointOverridesAttacking: ");
        stringBuffer.appendboolean_1(waypointBehaviorBase.isWaypointOverridesAttacking_0());
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: processWaypoint");
    }
    

    function processWaypointTracked_2(associatedAdvancedRTSGameLayer, waypointBehaviorBase) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(" currentPathGeographicMapCellPosition: ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", waypointBehaviorBase.getCurrentPathGeographicMapCellPosition_0()));
        stringBuffer.append_1(" nextUnvisitedPathGeographicMapCellPosition: ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()));
        stringBuffer.append_1(" Tracked: ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", waypointBehaviorBase.getCurrentGeographicMapCellHistory_0().getTracked_0()));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: processWaypoint");
    }
    

    function processWaypointTrackedVisit_2(associatedAdvancedRTSGameLayer, geographicMapCellPosition) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(" Visited: ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", geographicMapCellPosition));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: processWaypoint");
    }
    

    function processWaypointTrackedWithoutProgress_2(associatedAdvancedRTSGameLayer, reason) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(reason), "toString_0"), this, "turnTo");
    }
    

    function wander_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(associatedAdvancedRTSGameLayer, "getName_0"), this, "wander");
    }
    

    function targetDestroyed_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" Target Destroyed"), "toString_0"), this, "selected: processTargeting");
    }
    

    function processTargeting_3(associatedAdvancedRTSGameLayer, dx, dy) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(this.positionStrings.DX_LABEL);
        stringBuffer.appendint_1(dx);
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(this.positionStrings.DY_LABEL);
        stringBuffer.appendint_1(dy);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: processTargeting");
    }
    

    function processTargetingNonWayPoint_3(associatedAdvancedRTSGameLayer, dx, dy) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(" Targeting Non Waypoint ");
        stringBuffer.append_1(this.positionStrings.DX_LABEL);
        stringBuffer.appendint_1(dx);
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(this.positionStrings.DY_LABEL);
        stringBuffer.appendint_1(dy);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: processTargeting");
    }
    

    function removeWaypoint_4(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(::jcall(unitWaypointBehavior2, "getName_0"));
        stringBuffer.append_1(" remove: ");
        stringBuffer.append_1(::jcall(waypointLayer, "getName_0"));
        stringBuffer.append_1(" because: ");
        stringBuffer.append_1(reason);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: removeWaypoint");
    }
    

    function removeWaypointList_3(associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(::jcall(unitWaypointBehavior2, "getName_0"));
        stringBuffer.append_1(" Waypoints: ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", list));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: removeWaypoint");
    }
    

    function removeWaypointClear_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" Clearing removed waypoint"), "toString_0"), this, "selected: removeWaypoint");
    }
    

    function clearTarget_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" Cleared Target"), "toString_0"), this, "selected: clearTarget");
    }
    

    function addWaypointFromUser_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(" Adding Waypoint to Selected: ");
        stringBuffer.append_1(::jcall(advancedRTSGameLayer, "getName_0"));
        if ((advancedRTSGameLayer.getParentLayer_0() != null)) {
            stringBuffer.append_1(" With Parent: ");
            stringBuffer.append_1(::jcall(advancedRTSGameLayer.getParentLayer_0(), "getName_0"));
        }
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: onWaypointEvent");
    }
    

    function targetMovedSoRetarget_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" - target moved so retargeting"), "toString_0"), this, "turnTo");
    }
}



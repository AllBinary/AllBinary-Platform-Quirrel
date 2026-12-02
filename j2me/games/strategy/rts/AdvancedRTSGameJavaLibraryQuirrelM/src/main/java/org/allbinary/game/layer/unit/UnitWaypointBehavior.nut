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
// package org.allbinary.game.layer.unit

::UnitWaypointBehavior <- class(::WaypointBehaviorBase) {
    static jclassname = "UnitWaypointBehavior";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " WaypointEventListenerInterface ";
    commonSeps = null;
    unitWaypointStrings = null;
    longWeaponRange = 0;
    sensorAction = null;
    completeTimeDelayHelper = null;
    currentGeographicMapCellHistoryP = null;
    lastPathGeographicMapCellPosition = null;
    currentPathGeographicMapCellPosition = null;
    FAKE_WAYPOINT_LAYER = null;
    targetList = null;
    possibleTargetList = null;
    associatedAdvancedRTSGameLayer = null;
    moving = false;
    movingFromStopped = false;
    waypointPathsListP = null;
    currentTargetDistance = 0;
    currentTargetLayerInterfaceP = null;
    trackingWaypoint = false;
    repeatedToLong = null;

    function initFields_UnitWaypointBehavior() {
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.unitWaypointStrings = ::UnitWaypointStrings.getInstance_0();
        this.longWeaponRange = 0;
        this.sensorAction = ::SensorActionFactory.getInstance_0().ATTACK;
        ;
        ;
        this.lastPathGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        this.currentPathGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        ;
        ;
        ;
        ;
        this.moving = false;
        this.movingFromStopped = false;
        this.waypointPathsListP = ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
        this.currentTargetDistance = ::Integer.staticGet_MAX_VALUE();
        this.currentTargetLayerInterfaceP = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
        this.trackingWaypoint = false;
        this.repeatedToLong = ::TimeDelayHelper().jinit_TimeDelayHelper_1(22000);
    }
    

    function jinit_UnitWaypointBehavior_2(associatedAdvancedRTSGameLayer, fakeWaypoint) {
        ::WaypointBehaviorBase.jinit_WaypointBehaviorBase_0.call(this);
        this.initFields_UnitWaypointBehavior();
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer;
        this.completeTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(30000);
        this.targetList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.possibleTargetList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.setWaypointPathsList_1(::BasicArrayListUtil.getInstance_0().getImmutableInstance_0());
        this.currentGeographicMapCellHistoryP = ::GeographicMapCellHistory().jinit_GeographicMapCellHistory_0();
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint;
        return this;
    }
    

    function initRange_1(weaponRange) {
        this.longWeaponRange = ::jint(weaponRange / 2);
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onWaypointEvent_1(event) {
        local advancedRTSGameLayer = event.getRtsLayer_0();
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.onWaypointEvent_2(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        if (this.associatedAdvancedRTSGameLayer.isSelected_0()) {
            this.addWaypointFromUser_1(advancedRTSGameLayer);
        } else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding_0()) {
            this.addWaypointFromBuilding_1(advancedRTSGameLayer);
        }
    }
    

    function addWaypointFromUser_1(advancedRTSGameLayer) {
    }
    

    function addWaypointFromBuilding_1(advancedRTSGameLayer) {
        if (((advancedRTSGameLayer == ::PrimaryWaypointHelper.getInstance_0().getWaypointLayer_0()) || (advancedRTSGameLayer.getParentLayer_0() == this.associatedAdvancedRTSGameLayer.getParentLayer_0()))) {
            if (!::jcall(this.targetList, "contains_1", advancedRTSGameLayer)) {
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuilding_2(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
                if (advancedRTSGameLayer.isDestroyed_0()) {
                    throw ::Exception().jinit_Exception_1(("Trying to add a dead: " + ::jstr(advancedRTSGameLayer)));
                }
                this.targetList.add_1(advancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuildingList_3(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetList);
            }
        }
    }
    

    function isWaypointListEmptyOrOnlyTargets_0() {
        return false;
    }
    

    function insertWaypoint_2(index, rtsLayer) {
        if (this.canInsertWaypoint_2(index, rtsLayer)) {
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypoint_4(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName_0());
            if (rtsLayer.isDestroyed_0()) {
                throw ::Exception().jinit_Exception_1(("Trying to add a dead: " + ::jstr(rtsLayer)));
            }
            this.targetList.addAt_2(index, rtsLayer);
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypointList_5(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName_0(), this.targetList);
            return true;
        }
        return false;
    }
    

    function move_0() {
        if (this.isMoving_0()) {
            this.setMovingFromStopped_1(false);
        } else {
            this.setMovingFromStopped_1(true);
        }
        this.setMoving_1(false);
    }
    

    function setRandomGeographicMapCellHistory_1(pathsList) {
        local size = pathsList.size_0();
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.setRandomGeographicMapCellHistoryList_2(this.associatedAdvancedRTSGameLayer, pathsList);
        if ((size > 0)) {
            local geographicMapCellPositionBasicArrayList = ::BasicArrayListUtil.getInstance_0().getRandom_1(pathsList);
            this.setGeographicMapCellHistoryPath_1(geographicMapCellPositionBasicArrayList);
        }
    }
    

    function setGeographicMapCellHistoryPath_1(geographicMapCellPositionBasicArrayList) {
        this.lastPathGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings.PATHING, ::BasicColorFactory.getInstance_0().GREEN);
        }
        this.currentGeographicMapCellHistoryP.init_0();
        this.associatedAdvancedRTSGameLayer.init_2(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList);
        this.setTrackingWaypoint_1(true);
        this.getCompleteTimeDelayHelper_0().setStartTimeTNT_0();
    }
    

    function canInsertWaypoint_2(index, rtsLayer) {
        if ((this.targetList.size_0() > 4)) {
        } else if (::jcall(this.targetList, "contains_1", rtsLayer)) {
        } else {
            return true;
        }
        return false;
    }
    

    function addBuildingChase_2(allbinaryLayer, cellPosition) {
    }
    

    function moveAwayFromBuilding_1(buildingLayer) {
        local geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0();
        local list = buildingLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0();
        if (::jcall(list, "contains_1", geographicMapCellPosition)) {
            if (this.insertWaypoint_2(0, this.FAKE_WAYPOINT_LAYER)) {
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.moveAwayFromBuilding_1(this.associatedAdvancedRTSGameLayer);
                this.setCurrentTargetLayerInterface_1(this.FAKE_WAYPOINT_LAYER);
                local pathsList = buildingLayer.getMoveOutOfBuildAreaPath_1(geographicMapCellPosition);
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory_1(pathsList);
            }
        }
    }
    

    function needToMove_0() {
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.needToMove_2(this.associatedAdvancedRTSGameLayer, this);
        if (((this.isTrackingWaypoint_0() || (this.sensorAction == ::SensorActionFactory.getInstance_0().EVADE)) || (((this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0()) && (this.getCurrentTargetDistance_0() >= ::jint(this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight_0())))))) {
            this.repeatedToLong.setStartTimeTNT_0();
            return true;
        }
        if (this.repeatedToLong.isTimeTNT_0()) {
            local message = ("Repeating too long: " + ::jstr(this.getMovementLogicAsString_0()));
            ::ForcedLogUtil.log_2(message, this.associatedAdvancedRTSGameLayer);
        }
        return false;
    }
    

    function getMovementLogicAsString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("isTrackingWaypoint: ");
        stringBuffer.appendboolean_1(this.isTrackingWaypoint_0());
        stringBuffer.append_1(" sensorAction: ");
        stringBuffer.append_1(this.sensorAction.name);
        stringBuffer.append_1(" getCurrentTargetLayerInterface: ");
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.currentTargetLayerInterfaceP));
        if ((this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            stringBuffer.append_1(" Target Range: ");
            stringBuffer.appendint_1(this.getCurrentTargetDistance_0());
            stringBuffer.append_1(" >= ");
            stringBuffer.appendint_1(::jint(this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight_0()));
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function isMovingFromStopped_0() {
        return this.movingFromStopped;
    }
    

    function setMovingFromStopped_1(movingFromStopped) {
        this.movingFromStopped = movingFromStopped;
    }
    

    function setWaypointPathsList_1(waypointPathsList) {
        this.waypointPathsListP = waypointPathsList;
    }
    

    function getWaypointPathsList_0() {
        return this.waypointPathsListP;
    }
    

    function isMoving_0() {
        return this.moving;
    }
    

    function setMoving_1(moving) {
        this.moving = moving;
    }
    

    function isTrackingWaypoint_0() {
        return this.trackingWaypoint;
    }
    

    function getPossibleTargetList_0() {
        return this.possibleTargetList;
    }
    

    function setLastPathGeographicMapCellPosition_1(lastPathGeographicMapCellPosition) {
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition;
    }
    

    function getLastPathGeographicMapCellPosition_0() {
        return this.lastPathGeographicMapCellPosition;
    }
    

    function setCurrentPathGeographicMapCellPosition_1(currentPathGeographicMapCellPosition) {
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition;
    }
    

    function getCurrentPathGeographicMapCellPosition_0() {
        return this.currentPathGeographicMapCellPosition;
    }
    

    function setSensorAction_1(sensorAction) {
        this.sensorAction = sensorAction;
    }
    

    function getSensorAction_0() {
        return this.sensorAction;
    }
    

    function setCurrentTargetLayerInterface_1(currentTargetLayerInterface) {
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface;
    }
    

    function getCurrentTargetLayerInterface_0() {
        return this.currentTargetLayerInterfaceP;
    }
    

    function setCurrentTargetDistance_1(currentTargetDistance) {
        this.currentTargetDistance = currentTargetDistance;
    }
    

    function getCurrentTargetDistance_0() {
        return this.currentTargetDistance;
    }
    

    function getCompleteTimeDelayHelper_0() {
        return this.completeTimeDelayHelper;
    }
    

    function getCurrentGeographicMapCellHistory_0() {
        return this.currentGeographicMapCellHistoryP;
    }
    

    function setTrackingWaypoint_1(trackingWaypoint) {
        this.trackingWaypoint = trackingWaypoint;
    }
}



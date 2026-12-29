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

::UnitWaypointBehavior2 <- class(::UnitWaypointBehavior) {
    static jclassname = "UnitWaypointBehavior2";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " ";
    static jclinitstate = [0, "UnitWaypointBehavior2"];
    logUtil = null;
    unitWaypointStrings_pUnitWaypointBehavior2 = null;
    basicColorFactory = null;
    layerDistanceUtil = null;
    pathFindingThreadPool = null;
    progressTimeDelayHelper = null;
    wanderPathsList = null;
    waypointPathRunnable = null;
    sensorRange = 0;
    closeRange = 0;
    nextUnvisitedPathGeographicMapCellPosition = null;
    afterNextUnvisitedPathGeographicMapCellPosition = null;
    waitingOnTargetPath = false;
    waitingOnWaypointPath = false;
    targetWithoutCachedPathLayerInterface = null;
    buildingSteeringVisitor = null;

    function initFields_UnitWaypointBehavior2() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.unitWaypointStrings_pUnitWaypointBehavior2 = ::UnitWaypointStrings.getInstance_0();
        this.basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.layerDistanceUtil = ::LayerDistanceUtil.getInstance_0();
        this.pathFindingThreadPool = ::PathFindingThreadPool.getInstance_0();
        ;
        ;
        ;
        this.sensorRange = 0;
        this.closeRange = 0;
        this.nextUnvisitedPathGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        this.afterNextUnvisitedPathGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        ;
        ;
        this.targetWithoutCachedPathLayerInterface = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
        this.buildingSteeringVisitor = ::UnitWaypointBehavior2_BuildingSteeringVisitor().jinit_UnitWaypointBehavior2_BuildingSteeringVisitor_1(this);
    }
    function staticGet_runningWaypointPathList() {
        if (::UnitWaypointBehavior2.jclinitstate[0] != 3) {
            ::jclinit(::UnitWaypointBehavior2);
            if (!("UnitWaypointBehavior2.runningWaypointPathList" in ::jstatic)) {
                ::jstatic["UnitWaypointBehavior2.runningWaypointPathList"] <- null;
                ::jstatic["UnitWaypointBehavior2.runningWaypointPathList"] <- ::BasicArrayListD().jinit_BasicArrayListD_0();
            }
        }
        return ::jstatic["UnitWaypointBehavior2.runningWaypointPathList"];
    }
    function staticSet_runningWaypointPathList(value) {
        if (::UnitWaypointBehavior2.jclinitstate[0] != 3) ::jclinit(::UnitWaypointBehavior2);
        ::jstatic["UnitWaypointBehavior2.runningWaypointPathList"] <- value;
        return value;
    };
    function staticGet_TARGET_DISTANCE() {
        if (!("UnitWaypointBehavior2.TARGET_DISTANCE" in ::jstatic)) ::jstatic["UnitWaypointBehavior2.TARGET_DISTANCE"] <- "Target Distance";
        return ::jstatic["UnitWaypointBehavior2.TARGET_DISTANCE"];
    }
    function staticSet_TARGET_DISTANCE(value) {
        if (::UnitWaypointBehavior2.jclinitstate[0] != 3) ::jclinit(::UnitWaypointBehavior2);
        ::jstatic["UnitWaypointBehavior2.TARGET_DISTANCE"] <- value;
        return value;
    };
    function staticGet_TARGET_LAYER() {
        if (!("UnitWaypointBehavior2.TARGET_LAYER" in ::jstatic)) ::jstatic["UnitWaypointBehavior2.TARGET_LAYER"] <- "Target Layer";
        return ::jstatic["UnitWaypointBehavior2.TARGET_LAYER"];
    }
    function staticSet_TARGET_LAYER(value) {
        if (::UnitWaypointBehavior2.jclinitstate[0] != 3) ::jclinit(::UnitWaypointBehavior2);
        ::jstatic["UnitWaypointBehavior2.TARGET_LAYER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UnitWaypointBehavior2, ["runningWaypointPathList", "TARGET_DISTANCE", "TARGET_LAYER"]);
    }
    

    function jinit_UnitWaypointBehavior2_2(ownerAdvancedRTSGameLayer, fakeWaypoint) {
        if (::UnitWaypointBehavior2.jclinitstate[0] != 3) ::jclinit(::UnitWaypointBehavior2);
        ::UnitWaypointBehavior.jinit_UnitWaypointBehavior_2.call(this, ownerAdvancedRTSGameLayer, fakeWaypoint);
        this.initFields_UnitWaypointBehavior2();
        this.progressTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(5000);
        this.wanderPathsList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local features = ::Features.getInstance_0();
        this.waypointPathRunnable = (::J2MEUtil.isHTML_0() ? ::MultipassWaypointPathRunnable().jinit_MultipassWaypointPathRunnable_0() : ::WaypointPathRunnable().jinit_WaypointPathRunnable_0());
        return this;
    }
    

    function initRange_1(weaponRange) {
        ::UnitWaypointBehavior.initRange_1.call(this, weaponRange);
        this.closeRange = weaponRange;
        this.sensorRange = ::jint(weaponRange * 4);
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.initRange_3(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange);
    }
    

    function getNextUnvisitedPathGeographicMapCellPosition_0() {
        return this.nextUnvisitedPathGeographicMapCellPosition;
    }
    

    function isRunning_0() {
        if (this.waypointPathRunnable.isRunning_0()) {
            return true;
        } else {
            return false;
        }
    }
    

    function processTick_1(allBinaryLayerManager) {
        if (this.waypointPathRunnable.isRunning_0()) {
            if ((this.waypointPathsListP != ::UnitWaypointBehavior2.staticGet_runningWaypointPathList())) {
                this.waypointPathRunnable.setRunning_1(false);
                if (this.waitingOnTargetPath) {
                    this.setTargetPath_0();
                } else if (this.waitingOnWaypointPath) {
                    this.setWaypointPath_1(this.waypointPathRunnable.getTargetLayer_0());
                } else {
                    throw ::Exception().jinit_Exception_1("Should not happen");
                }
            } else {
                return;
            }
        }
        this.processTargetList_0();
        if (!this.waypointPathRunnable.isRunning_0()) {
            this.processWaypoint_0();
        } else {
            return;
        }
        if (!this.waypointPathRunnable.isRunning_0()) {
            this.processTargeting_0();
        } else {
            return;
        }
        if (!this.waypointPathRunnable.isRunning_0()) {
            this.teleportIfNoProgress_0();
        } else {
            return;
        }
    }
    

    function onEnemyMovement_1(layerInterface) {
        local anotherTargetDistance = this.layerDistanceUtil.getDistance_2(this.associatedAdvancedRTSGameLayer, layerInterface);
        if ((layerInterface == this.currentTargetLayerInterfaceP)) {
            this.setCurrentTargetDistance_1(anotherTargetDistance);
        } else {
            this.processPossibleTarget_2(layerInterface, anotherTargetDistance);
        }
    }
    

    function processPossibleTarget_2(layerInterface, anotherTargetDistance) {
        local isShorterThanCurrentTargetDistance = (this.getCurrentTargetDistance_0() > anotherTargetDistance);
        local isCurrentTargetDestroyed = ((this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0()) && this.currentTargetLayerInterfaceP.isDestroyed_0());
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTarget_6(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
        if (((this.isWaypointListEmptyOrOnlyTargets_0() && this.isInSensorRange_2(layerInterface, anotherTargetDistance)) && ((isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)))) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processSetTarget_4(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTarget_2(layerInterface, anotherTargetDistance);
        } else if ((this.isCloseRange_2(layerInterface, anotherTargetDistance) && ((isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)))) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTargetCloser_4(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTarget_2(layerInterface, anotherTargetDistance);
        }
    }
    

    function teleportIfNoProgress_0() {
        if ((this.isTrackingWaypoint_0() || this.associatedAdvancedRTSGameLayer.getParentLayer_0().isDestroyed_0())) {
            if ((this.progressTimeDelayHelper.isTimeTNT_0() && (this.nextUnvisitedPathGeographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION()))) {
                this.associatedAdvancedRTSGameLayer.teleportTo_1(this.nextUnvisitedPathGeographicMapCellPosition);
            }
            if (this.getCompleteTimeDelayHelper_0().isTimeTNT_0()) {
                local geographicMapCellPosition = this.currentGeographicMapCellHistoryP.getTracked_0().get_1((this.currentGeographicMapCellHistoryP.getSize_0() - 1));
                this.associatedAdvancedRTSGameLayer.teleportTo_1(geographicMapCellPosition);
            }
        }
    }
    

    function setTarget_2(layerInterface, anotherTargetDistance) {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTarget_4(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pUnitWaypointBehavior2.TARGET, ::BasicColorFactory.getInstance_0().GREEN);
        this.associatedAdvancedRTSGameLayer.setLoad_1(0);
        this.setCurrentTargetDistance_1(anotherTargetDistance);
        this.setCurrentTargetLayerInterface_1(layerInterface);
        this.setTrackingWaypoint_1(false);
        this.targetList.clear_0();
        if ((!this.isCloseRange_2(layerInterface, anotherTargetDistance) && this.canInsertWaypoint_2(0, this.currentTargetLayerInterfaceP))) {
            local geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0();
            local pathFindingLayerInterface = (this.currentTargetLayerInterfaceP);
            local waypoint = pathFindingLayerInterface.getWaypointBehavior_0().getWaypoint_0();
            local list = waypoint.getPathsListFromCacheOnly_1(geographicMapCellPosition);
            this.setWaypointPathsList_1(list);
            if ((this.waypointPathsListP == null)) {
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP;
            } else if ((this.waypointPathsListP.size_0() != 0)) {
                this.setTargetPath_0();
            }
        }
    }
    

    function setTargetPath_0() {
        if ((this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            if (this.currentTargetLayerInterfaceP.isDestroyed_0()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPath_1(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pUnitWaypointBehavior2.KILL, this.basicColorFactory.ORANGE);
                this.clearTarget_0();
                return;
            }
            if ((this.currentTargetLayerInterfaceP == this.waypointPathRunnable.getTargetLayer_0())) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPathIgnoreNewPath_2(this.associatedAdvancedRTSGameLayer, this);
                this.insertWaypoint_2(0, this.currentTargetLayerInterfaceP);
                this.setRandomGeographicMapCellHistory_1(this.waypointPathsListP);
            }
        }
    }
    

    function setGeographicMapCellHistoryPath_1(geographicMapCellPositionBasicArrayList) {
        this.setCurrentPathGeographicMapCellPosition_1(::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION());
        this.nextUnvisitedPathGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        ::UnitWaypointBehavior.setGeographicMapCellHistoryPath_1.call(this, geographicMapCellPositionBasicArrayList);
    }
    

    function processWaypoint_0() {
        local size = this.targetList.size_0();
        if ((size > 0)) {
            local targetLayer = this.targetList.get_1(0);
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypoint_4(this.associatedAdvancedRTSGameLayer, this, targetLayer, size);
            if (targetLayer.isDestroyed_0()) {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pUnitWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, this.basicColorFactory.YELLOW);
                this.removeWaypoint_2(targetLayer, this.unitWaypointStrings_pUnitWaypointBehavior2.WAYPOINT_DESTROYED);
            } else {
                local geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0();
                if (this.isTrackingWaypoint_0()) {
                    this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTracked_2(this.associatedAdvancedRTSGameLayer, this);
                    if (this.visitIfAtMidPoint_1(geographicMapCellPosition)) {
                        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTrackedVisit_2(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
                    }
                    if ((this.currentGeographicMapCellHistoryP.isAllVisited2_0() && (this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
                        local oldWaypointLayer = this.currentTargetLayerInterfaceP;
                        oldWaypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1(this.associatedAdvancedRTSGameLayer);
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pUnitWaypointBehavior2.ALL_VISITED_SHORT, this.basicColorFactory.GREEN);
                        this.removeWaypoint_2(this.currentTargetLayerInterfaceP, this.unitWaypointStrings_pUnitWaypointBehavior2.ALL_VISITED);
                    }
                } else if (((this.currentTargetLayerInterfaceP == null) || this.waypointOverridesAttacking)) {
                    local list = targetLayer.getWaypointBehavior_0().getWaypoint_0().getPathsListFromCacheOnly_1(geographicMapCellPosition);
                    this.setWaypointPathsList_1(list);
                    if ((this.waypointPathsListP == null)) {
                        this.waitingOnWaypointPath = true;
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pUnitWaypointBehavior2.THINKING, this.basicColorFactory.GREEN);
                        this.runWaypointPathTask_1(targetLayer);
                        return;
                    }
                    this.setWaypointPath_1(targetLayer);
                }
            }
        }
    }
    

    function wander_0() {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2_0()) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.wander_1(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pUnitWaypointBehavior2.WANDERING, this.basicColorFactory.RED);
            this.wanderPathsList.clear_0();
            this.wanderPathsList.add_1(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList_0());
            this.setRandomGeographicMapCellHistory_1(this.wanderPathsList);
        }
        this.visitIfAtMidPoint_1(this.getCurrentPathGeographicMapCellPosition_0());
        this.updateCurrentPathGeographicMapCellPosition_0();
        this.associatedAdvancedRTSGameLayer.trackTo_1(this.unitWaypointStrings_pUnitWaypointBehavior2.NEXT_PATH_NODE);
    }
    

    function visitIfAtMidPoint_1(geographicMapCellPosition) {
        local unitLayer = this.associatedAdvancedRTSGameLayer;
        if (((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && (this.nextUnvisitedPathGeographicMapCellPosition == geographicMapCellPosition))) {
            local point = geographicMapCellPosition.getMidPoint_0();
            local afterNextPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint_0();
            local beyondMidPoint = true;
            if ((geographicMapCellPosition.getColumn_0() == this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn_0())) {
            } else if ((point.getX_0() < afterNextPoint.getX_0())) {
                if (((unitLayer.getXP_0() + unitLayer.getHalfWidth_0()) < point.getX_0())) {
                    beyondMidPoint = false;
                }
            } else {
                if (((unitLayer.getXP_0() + unitLayer.getHalfWidth_0()) > point.getX_0())) {
                    beyondMidPoint = false;
                }
            }
            if ((geographicMapCellPosition.getRow_0() == this.afterNextUnvisitedPathGeographicMapCellPosition.getRow_0())) {
            } else if ((point.getY_0() < afterNextPoint.getY_0())) {
                if (((unitLayer.getYP_0() + unitLayer.getHalfHeight_0()) < point.getY_0())) {
                    beyondMidPoint = false;
                }
            } else {
                if (((unitLayer.getYP_0() + unitLayer.getHalfHeight_0()) > point.getY_0())) {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint) {
                return this.currentGeographicMapCellHistoryP.visit_1(geographicMapCellPosition);
            }
        }
        return false;
    }
    

    function processTargetList_0() {
        this.targetWithoutCachedPathLayerInterface = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
        for (local index = ::jint(this.getPossibleTargetList_0().size_0() - 1); (index >= 0); index--) {
            local layerInterface = this.getPossibleTargetList_0().get_1(index);
            if (layerInterface.isDestroyed_0()) {
                this.getPossibleTargetList_0().remove_1(layerInterface);
            } else {
                this.onEnemyMovement_1(layerInterface);
            }
        }
        if ((this.targetWithoutCachedPathLayerInterface != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            this.waitingOnTargetPath = true;
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pUnitWaypointBehavior2.THINKING_ABOUT_TARGET, this.basicColorFactory.GREEN);
            this.runWaypointPathTask_1(this.currentTargetLayerInterfaceP);
        }
        this.getPossibleTargetList_0().clear_0();
    }
    

    function processTargeting_0() {
        if (((this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0()) && ((this.isInSensorRange_2(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance_0()) || this.isTrackingWaypoint_0())))) {
            if (this.currentTargetLayerInterfaceP.isDestroyed_0()) {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.targetDestroyed_1(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pUnitWaypointBehavior2.KILL, this.basicColorFactory.ORANGE);
                this.clearTarget_0();
                return;
            }
            local dx = 0;
            local dy = 0;
            if (this.isTrackingWaypoint_0()) {
                this.updateCurrentPathGeographicMapCellPosition_0();
                local point = this.nextUnvisitedPathGeographicMapCellPosition.getMidPoint_0();
                dx = ((this.associatedAdvancedRTSGameLayer.getXP_0() + this.associatedAdvancedRTSGameLayer.getHalfWidth_0()) - point.getX_0());
                dy = ((this.associatedAdvancedRTSGameLayer.getYP_0() + this.associatedAdvancedRTSGameLayer.getHalfHeight_0()) - point.getY_0());
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargeting_3(this.associatedAdvancedRTSGameLayer, dx, dy);
            } else {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargetingNonWayPoint_3(this.associatedAdvancedRTSGameLayer, dx, dy);
                dx = (((this.associatedAdvancedRTSGameLayer.getXP_0() + this.associatedAdvancedRTSGameLayer.getHalfWidth_0())) - ((this.currentTargetLayerInterfaceP.getXP_0() + this.currentTargetLayerInterfaceP.getHalfWidth_0())));
                dy = (((this.associatedAdvancedRTSGameLayer.getYP_0() + this.associatedAdvancedRTSGameLayer.getHalfHeight_0())) - ((this.currentTargetLayerInterfaceP.getYP_0() + this.currentTargetLayerInterfaceP.getHalfHeight_0())));
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY_2(dx, dy);
        } else {
            if (this.associatedAdvancedRTSGameLayer.getParentLayer_0().isDestroyed_0()) {
                this.wander_0();
            } else {
                if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates) {
                    this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pUnitWaypointBehavior2.STOP, this.basicColorFactory.YELLOW);
                }
                this.associatedAdvancedRTSGameLayer.allStop_0();
            }
        }
    }
    

    function updateCurrentPathGeographicMapCellPosition_0() {
        this.setLastPathGeographicMapCellPosition_1(this.getCurrentPathGeographicMapCellPosition_0());
        this.setCurrentPathGeographicMapCellPosition_1(this.nextUnvisitedPathGeographicMapCellPosition);
        this.nextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getFirstUnvisited_0();
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast_1(this.nextUnvisitedPathGeographicMapCellPosition);
        if ((this.getCurrentPathGeographicMapCellPosition_0() != this.nextUnvisitedPathGeographicMapCellPosition)) {
            this.progressTimeDelayHelper.setStartTimeTNT_0();
        }
    }
    

    function setWaypointPath_1(waypointLayer) {
        if ((this.waypointPathsListP.size_0() != 0)) {
            this.setCurrentTargetLayerInterface_1(waypointLayer);
            local MAX = ::Integer.staticGet_MAX_VALUE();
            this.setCurrentTargetDistance_1(MAX);
            this.setRandomGeographicMapCellHistory_1(this.waypointPathsListP);
        } else {
            waypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(this.unitWaypointStrings_pUnitWaypointBehavior2.ALREADY_THERE_SHORT, this.basicColorFactory.YELLOW);
            this.removeWaypoint_2(waypointLayer, this.unitWaypointStrings_pUnitWaypointBehavior2.ALREADY_THERE);
        }
    }
    

    function runWaypointPathTask_1(waypointLayer) {
        this.setWaypointPathsList_1(::UnitWaypointBehavior2.staticGet_runningWaypointPathList());
        if (this.waypointPathRunnable.isRunning_0()) {
            throw ::Exception().jinit_Exception_1("Should never be running here");
        }
        this.waypointPathRunnable.setRunning_1(true);
        this.waypointPathRunnable.setUnitLayer_1(this.associatedAdvancedRTSGameLayer);
        this.waypointPathRunnable.setTargetLayer_1(waypointLayer);
        this.pathFindingThreadPool.runTask_1(this.waypointPathRunnable);
    }
    

    function removeWaypoint_2(waypointLayer, reason) {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypoint_4(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
        this.targetList.remove_1(waypointLayer);
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointList_3(this.associatedAdvancedRTSGameLayer, this, this.targetList);
        if ((this.currentTargetLayerInterfaceP == waypointLayer)) {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointClear_1(this.associatedAdvancedRTSGameLayer);
            this.clearTarget_0();
        }
    }
    

    function clearTarget_0() {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.clearTarget_1(this.associatedAdvancedRTSGameLayer);
        this.setCurrentTargetLayerInterface_1(::CollidableDestroyableDamageableLayer.getNullInstance_0());
        this.setTrackingWaypoint_1(false);
        local MAX = ::Integer.staticGet_MAX_VALUE();
        this.setCurrentTargetDistance_1(MAX);
        ::TrackingEventHandler.getInstance_0().fireEvent_1(this.associatedAdvancedRTSGameLayer.getTrackingEvent_0());
    }
    

    function isWaypointListEmptyOrOnlyTargets_0() {
        local list = this.targetList;
        if ((list.size_0() == 0)) {
            return true;
        }
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            local layerInterface = list.get_1(index);
            if (layerInterface.isWaypointListEmptyOrOnlyTargets_0()) {
                return false;
            }
        }
        return true;
    }
    

    function isCloseRange_2(layerInterface, targetDistance) {
        return (targetDistance < (this.closeRange + layerInterface.getHalfHeight_0()));
    }
    

    function isInSensorRange_2(layerInterface, targetDistance) {
        return (targetDistance < (this.sensorRange + layerInterface.getHalfHeight_0()));
    }
    

    function getCurrentTargetingStateString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        if ((this.currentTargetLayerInterfaceP != ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            stringBuffer.append_1(::UnitWaypointBehavior2.staticGet_TARGET_LAYER());
            stringBuffer.append_1(this.commonSeps.SPACE);
            stringBuffer.append_1(::jcall(this.currentTargetLayerInterfaceP, "getName_0"));
            stringBuffer.append_1(" with ");
            stringBuffer.append_1(::UnitWaypointBehavior2.staticGet_TARGET_DISTANCE());
            stringBuffer.append_1(this.commonSeps.SPACE);
            stringBuffer.appendint_1(::jint(this.getCurrentTargetDistance_0()));
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function addWaypointFromUser_1(advancedRTSGameLayer) {
        if (advancedRTSGameLayer.isDestroyed_0()) {
            throw ::Exception().jinit_Exception_1(("Trying to add a dead: " + ::jstr(advancedRTSGameLayer)));
        }
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.addWaypointFromUser_2(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        this.targetList.clear_0();
        this.targetList.add_1(advancedRTSGameLayer);
        this.clearTarget_0();
    }
    

    function addBuildingChase_2(allbinaryLayer, cellPosition) {
        if (!::jcall(this.buildingSteeringVisitor.getList_0(), "contains_1", allbinaryLayer)) {
            this.buildingSteeringVisitor.getList_0().add_1(allbinaryLayer);
            this.buildingSteeringVisitor.getPositionList_0().add_1(cellPosition);
        }
        if (!::jcall(this.getSteeringVisitorList_0(), "contains_1", this.buildingSteeringVisitor)) {
            this.getSteeringVisitorList_0().add_1(this.buildingSteeringVisitor);
        }
    }
    

    function buildingChase_2(allbinaryLayer, cellPosition) {
        return this.associatedAdvancedRTSGameLayer.buildingChase_2(allbinaryLayer, cellPosition);
    }
}

::UnitWaypointBehavior2_BuildingSteeringVisitor <- class(::SteeringVisitor) {
    static jclassname = "UnitWaypointBehavior2_BuildingSteeringVisitor";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " ";
    jouter = null;
    positionList = null;

    function initFields_UnitWaypointBehavior2_BuildingSteeringVisitor() {
            ;
            this.positionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
        

        function visit_1(anyType) {
            local logUtil = ::LogUtil.getInstance_0();
            try {
                if ((this.getList_0().size_0() > 0)) {
                    local allbinaryLayer = this.getList_0().get_1(0);
                    local cellPosition = this.getPositionList_0().get_1(0);
                    local clear = this.jouter.buildingChase_2(allbinaryLayer, cellPosition);
                    if (clear) {
                        this.getList_0().clear_0();
                        this.positionList.clear_0();
                        return ::NullUtil.getInstance_0().NULL_OBJECT;
                    }
                    return ::BooleanFactory.getInstance_0().FALSE;
                }
                return ::NullUtil.getInstance_0().NULL_OBJECT;
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, this, "visit", e);
                return ::NullUtil.getInstance_0().NULL_OBJECT;
                } else {
                    throw jcaught0;
                }
            }
        }
        

        function getPositionList_0() {
            return this.positionList;
        }
        

        function jinit_UnitWaypointBehavior2_BuildingSteeringVisitor_1(jouter) {
            ::SteeringVisitor.jinit_SteeringVisitor_0.call(this);
            this.initFields_UnitWaypointBehavior2_BuildingSteeringVisitor();
            this.jouter = jouter;
            return this;
        }
}



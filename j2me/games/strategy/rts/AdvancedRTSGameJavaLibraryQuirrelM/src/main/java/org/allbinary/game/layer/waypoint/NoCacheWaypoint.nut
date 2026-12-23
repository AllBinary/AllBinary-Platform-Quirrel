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
// package org.allbinary.game.layer.waypoint

::NoCacheWaypoint <- class(::WaypointBase) {
    static jclassname = "NoCacheWaypoint";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " BuildingEventListenerInterface ";
    ownerLayer = null;

    function initFields_NoCacheWaypoint() {
        ;
    }
    

    function jinit_NoCacheWaypoint_2(ownerLayer, sound) {
        ::WaypointBase.jinit_WaypointBase_1.call(this, sound);
        this.initFields_NoCacheWaypoint();
        this.ownerLayer = ownerLayer;
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        ::WaypointBase.setAllBinaryGameLayerManager_1.call(this, allBinaryGameLayerManager);
    }
    

    function releaseCachedPaths_0() {
    }
    

    function getPathsListFromCacheOnly_1(geographicMapCellPosition) {
        return ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
    }
    

    function getPathsListRunnable_1(geographicMapCellPosition) {
        return this.createPaths_1(geographicMapCellPosition);
    }
    

    function getEndGeographicMapCellPosition_1(startGeographicMapCellPosition) {
        local endList = this.ownerLayer.getEndGeographicMapCellPositionList_0();
        local endGeographicMapCellPosition = ::BasicArrayListUtil.getInstance_0().getRandom_1(endList);
        if ((startGeographicMapCellPosition == endGeographicMapCellPosition)) {
            for (local index = ::jint(endList.size_0() - 1); (index >= 0); index--) {
                endGeographicMapCellPosition = endList.get_1(index);
                if ((startGeographicMapCellPosition != endGeographicMapCellPosition)) {
                    break;
                }
            }
        }
        return endGeographicMapCellPosition;
    }
    

    function createPaths_1(startGeographicMapCellPosition) {
        local endGeographicMapCellPosition = this.getEndGeographicMapCellPosition_1(startGeographicMapCellPosition);
        if ((endGeographicMapCellPosition == null)) {
            return ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
        }
        if ((startGeographicMapCellPosition == endGeographicMapCellPosition)) {
            if (this.ownerLayer.shouldHandleStartSameAsEnd_0()) {
                return ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
            } else {
                throw ::Exception().jinit_Exception_1(("Start should not be End: " + ::jstr(endGeographicMapCellPosition)));
            }
        }
        local geographicMapCompositeInterface = this.allBinaryGameLayerManagerP;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        local raceTrackGeographicMap = geographicMapInterface;
        local raceTrackGeographicMapCellTypeFactory = raceTrackGeographicMap.getGeographicMapCellTypeFactory_0();
        local customMapGenerator = raceTrackGeographicMap.getCustomMapGenerator_0();
        customMapGenerator.copyMapIntoCustomMap_0();
        local customMapArray = customMapGenerator.getCustomMapArray_0();
        { let jan1 = customMapArray[startGeographicMapCellPosition.getRow_0()]; let jix1 = startGeographicMapCellPosition.getColumn_0(); jan1[jix1] = raceTrackGeographicMapCellTypeFactory.getStartType_0() };
        { let jan1 = customMapArray[endGeographicMapCellPosition.getRow_0()]; let jix1 = endGeographicMapCellPosition.getColumn_0(); jan1[jix1] = raceTrackGeographicMapCellTypeFactory.getEndType_0() };
        local pathFindingInfo = ::PathFindingInfoFactory.getInstance_0().getInstancePathFindingInfo_2(raceTrackGeographicMap, customMapArray);
        local list = ::PathGenerator.getInstance_0().getInstanceNoCache_3(geographicMapInterface, pathFindingInfo, 2);
        if ((list.size_0() < 1)) {
            throw ::Exception().jinit_Exception_1("Path may have been cleared by clearing caching");
        }
        return list;
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onBuildingEvent_1(event) {
    }
    

    function reset_0() {
        this.getConnectedWaypointList_0().clear_0();
    }
    

    function visit_1(unitLayer) {
        if ((unitLayer.getGroupInterface_0()[0] != this.ownerLayer.getGroupInterface_0()[0])) {
            return;
        }
        local size = this.getConnectedWaypointList_0().size_0();
        if ((size > 0)) {
            local unitWaypointBehavior = unitLayer.getWaypointBehavior_0();
            while ((this.getConnectedWaypointList_0().size_0() > 0)) {
                local rtsLayer = this.getConnectedWaypointList_0().get_1(0);
                if (rtsLayer.isDestroyed_0()) {
                    this.getConnectedWaypointList_0().remove_1(rtsLayer);
                } else {
                    unitLayer.handleCost_1(this.ownerLayer);
                    unitWaypointBehavior.insertWaypoint_2(0, rtsLayer);
                    break;
                }
            }
        }
    }
}



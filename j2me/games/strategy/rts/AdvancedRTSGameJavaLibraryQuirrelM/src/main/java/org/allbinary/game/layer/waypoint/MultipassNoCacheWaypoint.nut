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

::MultipassNoCacheWaypoint <- class(::WaypointBase) {
    static jclassname = "MultipassNoCacheWaypoint";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " BuildingEventListenerInterface ";
    logUtil = null;
    ownerLayer = null;

    function initFields_MultipassNoCacheWaypoint() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_MultipassNoCacheWaypoint_2(ownerLayer, sound) {
        ::WaypointBase.jinit_WaypointBase_1.call(this, sound);
        this.initFields_MultipassNoCacheWaypoint();
        this.ownerLayer = ownerLayer;
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        ::WaypointBase.setAllBinaryGameLayerManager_1.call(this, allBinaryGameLayerManager);
    }
    

    function releaseCachedPaths_0() {
    }
    

    function getPathFindingInfo_1(geographicMapCellPosition) {
        local startGeographicMapCellPosition = geographicMapCellPosition;
        local endGeographicMapCellPosition = this.getEndGeographicMapCellPosition_1(startGeographicMapCellPosition);
        if ((endGeographicMapCellPosition == null)) {
            return ::PathFindingInfo.staticGet_NULL_PATH_FINDING_INFO();
        }
        if ((startGeographicMapCellPosition == endGeographicMapCellPosition)) {
            if (this.ownerLayer.shouldHandleStartSameAsEnd_0()) {
                return ::PathFindingInfo.staticGet_NULL_PATH_FINDING_INFO();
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
        return pathFindingInfo;
    }
    

    function getPathsList_3(geographicMapCellPosition, pathFindingInfo, multipassState) {
        try {
            if ((pathFindingInfo == null)) {
                this.logUtil.putF_3(("pathFindingInfo: " + ::jstr(pathFindingInfo)), this, "getPathsList");
                return ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
            }
            local geographicMapCompositeInterface = this.allBinaryGameLayerManagerP;
            local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            local list = ::PathGenerator.getInstance_0().createN_4(geographicMapInterface, pathFindingInfo, 2, multipassState);
            if (((list != null) && (list != ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0()))) {
                if ((list.size_0() < 1)) {
                    throw ::Exception().jinit_Exception_1("Path may have been cleared by clearing caching");
                }
                return list;
            }
            return ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "getPathsList", e);
            return ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
            } else {
                throw jcaught0;
            }
        }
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



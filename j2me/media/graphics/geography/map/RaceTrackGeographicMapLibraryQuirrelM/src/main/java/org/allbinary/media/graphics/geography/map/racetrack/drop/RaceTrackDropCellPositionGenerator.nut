/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.media.graphics.geography.map.racetrack.drop

::RaceTrackDropCellPositionGenerator <- class(::BaseDropCellPositionGenerator) {
    static jclassname = "RaceTrackDropCellPositionGenerator";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack.drop";
    static jinterfaces = " ";
    list = null;
    timeDelayHelper = null;
    STRAIGHTAWAY = 0;
    raceTrackGeographicMap = null;
    raceTrackGeographicMapCellTypeFactory = null;
    basicArrayListUtil = null;

    function initFields_RaceTrackDropCellPositionGenerator() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        this.STRAIGHTAWAY = 4;
        this.raceTrackGeographicMap = ::NullRaceTrackGeographicMap.staticGet_NULL_RACE_TRACK_GEOGRAPHIC_MAP();
        this.raceTrackGeographicMapCellTypeFactory = ::GeographicMapCellTypeFactory.getInstance_0();
        this.basicArrayListUtil = ::BasicArrayListUtil.getInstance_0();
    }
    

    function jinit_RaceTrackDropCellPositionGenerator_0() {
        ::BaseDropCellPositionGenerator.jinit_BaseDropCellPositionGenerator_0.call(this);
        this.initFields_RaceTrackDropCellPositionGenerator();
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(10000);
        return this;
    }
    

    function init_0() {
        this.list.clear_0();
    }
    

    function isDropAllowedAt_1(geographicMapCellPosition) {
        local raceTrackGeographicMapCellType = this.raceTrackGeographicMap.getCellTypeAt_1(geographicMapCellPosition);
        local raceTrackGeographicMapCellTypeFactory = this.raceTrackGeographicMapCellTypeFactory;
        if (((raceTrackGeographicMapCellType == raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE) || (raceTrackGeographicMapCellType == raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE))) {
            return true;
        }
        return false;
    }
    

    function update_2(allBinaryGameLayerManager, geographicMapInterface) {
        this.init_0();
        local baseRaceTrackGeographicMap = geographicMapInterface;
        this.raceTrackGeographicMap = baseRaceTrackGeographicMap;
        this.raceTrackGeographicMapCellTypeFactory = baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory_0();
        local roadGeographicMapCellHistory = ::RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0();
        local trackedList = roadGeographicMapCellHistory.getTracked_0();
        local geographicMapCellPosition = null;
        local lastIndex = ::jint(trackedList.size_0() - 1);
        local total = 0;
        local ahead = 0;
        for (local index = lastIndex; (index > 0); index--) {
            geographicMapCellPosition = trackedList.get_1(index);
            total = 0;
            ahead = index;
            while (this.isDropAllowedAt_1(trackedList.get_1(ahead))) {
                total += (total != 2147483647 ? 1 : -4294967295);
                if ((total > this.STRAIGHTAWAY)) {
                    this.list.add_1(geographicMapCellPosition);
                    break;
                }
                ahead += (ahead != 2147483647 ? 1 : -4294967295);
                if ((ahead > lastIndex)) {
                    break;
                }
            }
        }
        local size = this.list.size_0();
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            this.drop_2(allBinaryGameLayerManager, index);
        }
    }
    

    function processTick_1(allBinaryLayerManager) {
        if (this.timeDelayHelper.isTime_1(::GameTickTimeDelayHelperFactory.getInstance_0().startTime)) {
            local index = this.basicArrayListUtil.getRandomIndex_1(this.list);
            this.drop_2(allBinaryLayerManager, index);
        }
    }
    

    function drop_2(allBinaryLayerManager, index) {
        throw ::Exception().jinit_Exception_1(::CommonStrings.getInstance_0().NOT_IMPLEMENTED);
    }
}



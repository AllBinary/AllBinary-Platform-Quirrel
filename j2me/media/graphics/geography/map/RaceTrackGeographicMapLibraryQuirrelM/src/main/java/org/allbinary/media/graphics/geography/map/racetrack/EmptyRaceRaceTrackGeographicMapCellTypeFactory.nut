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
// package org.allbinary.media.graphics.geography.map.racetrack

::EmptyRaceRaceTrackGeographicMapCellTypeFactory <- class(::RaceTrackGeographicMapCellTypeFactory) {
    static jclassname = "EmptyRaceRaceTrackGeographicMapCellTypeFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";

    function initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory() {
    }
    function staticGet_instanceC() {
        if (!("EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC" in ::jstatic)) {
            ::jstatic["EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC"] <- null;
            ::jstatic["EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC"] <- ::EmptyRaceRaceTrackGeographicMapCellTypeFactory().jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0();
        }
        return ::jstatic["EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC"];
    }
    function staticSet_instanceC(value) {
        ::jstatic["EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::EmptyRaceRaceTrackGeographicMapCellTypeFactory.staticGet_instanceC();
    }
    

    function jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0() {
        ::RaceTrackGeographicMapCellTypeFactory.jinit_RaceTrackGeographicMapCellTypeFactory_0.call(this);
        this.initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory();
        local commonStrings = ::CommonStrings.getInstance_0();
        this.EMPTY_CELL_TYPE = ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4(commonStrings.EMPTY, 0, ::PathFindingNodeCostInfoData.getInstance_0().MAX_NODE_COST, 1);
        this.EASY_CELL_TYPE = ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Easy", 19, 1, 0);
        this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
        return this;
    }
}



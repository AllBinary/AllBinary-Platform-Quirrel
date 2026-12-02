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

::CloseLoopRaceTrackGeographicMapCellTypeFactory <- class(::RaceTrackGeographicMapCellTypeFactory) {
    static jclassname = "CloseLoopRaceTrackGeographicMapCellTypeFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";

    function initFields_CloseLoopRaceTrackGeographicMapCellTypeFactory() {
    }
    function staticGet_instanceC() {
        if (!("CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC" in ::jstatic)) {
            ::jstatic["CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC"] <- null;
            ::jstatic["CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC"] <- ::CloseLoopRaceTrackGeographicMapCellTypeFactory().jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory_0();
        }
        return ::jstatic["CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC"];
    }
    function staticSet_instanceC(value) {
        ::jstatic["CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::CloseLoopRaceTrackGeographicMapCellTypeFactory.staticGet_instanceC();
    }
    

    function jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory_0() {
        ::RaceTrackGeographicMapCellTypeFactory.jinit_RaceTrackGeographicMapCellTypeFactory_0.call(this);
        this.initFields_CloseLoopRaceTrackGeographicMapCellTypeFactory();
        this.EMPTY_CELL_TYPE = ::EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance_0().EMPTY_CELL_TYPE;
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE;
        this.FINISH_LINE_ROAD_CELL_TYPE = this.START_LINE_ROAD_CELL_TYPE;
        return this;
    }
}



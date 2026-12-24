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

::RaceTrackGeographicMapCellTypeFactory <- class(::GeographicMapCellTypeFactory) {
    static jclassname = "RaceTrackGeographicMapCellTypeFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    static jclinitstate = [0, "RaceTrackGeographicMapCellTypeFactory"];
    EMPTY_CELL_TYPE = null;
    EASY_CELL_TYPE = null;
    BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = null;
    BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = null;
    TOP_LEFT_TURN_ROAD_CELL_TYPE = null;
    TOP_RIGHT_TURN_ROAD_CELL_TYPE = null;
    HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = null;
    VERTICAL_STRAIGHT_ROAD_CELL_TYPE = null;
    START_LINE_ROAD_CELL_TYPE = null;
    DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = null;
    FINISH_LINE_ROAD_CELL_TYPE = null;

    function initFields_RaceTrackGeographicMapCellTypeFactory() {
        this.EMPTY_CELL_TYPE = ::GeographicMapCellType().jinit_GeographicMapCellType_2(0, ::jint(-1));
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.FINISH_LINE_ROAD_CELL_TYPE = ::GeographicMapCellType.staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE();
    }
    function staticGet_instanceC() {
        if (::RaceTrackGeographicMapCellTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::RaceTrackGeographicMapCellTypeFactory);
            if (!("RaceTrackGeographicMapCellTypeFactory.instanceC" in ::jstatic)) {
                ::jstatic["RaceTrackGeographicMapCellTypeFactory.instanceC"] <- null;
                ::jstatic["RaceTrackGeographicMapCellTypeFactory.instanceC"] <- ::RaceTrackGeographicMapCellTypeFactory().jinit_RaceTrackGeographicMapCellTypeFactory_0();
            }
        }
        return ::jstatic["RaceTrackGeographicMapCellTypeFactory.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::RaceTrackGeographicMapCellTypeFactory.jclinitstate[0] != 3) ::jclinit(::RaceTrackGeographicMapCellTypeFactory);
        ::jstatic["RaceTrackGeographicMapCellTypeFactory.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RaceTrackGeographicMapCellTypeFactory, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::RaceTrackGeographicMapCellTypeFactory.staticGet_instanceC();
    }
    

    function jinit_RaceTrackGeographicMapCellTypeFactory_0() {
        if (::RaceTrackGeographicMapCellTypeFactory.jclinitstate[0] != 3) ::jclinit(::RaceTrackGeographicMapCellTypeFactory);
        ::GeographicMapCellTypeFactory.jinit_GeographicMapCellTypeFactory_0.call(this);
        this.initFields_RaceTrackGeographicMapCellTypeFactory();
        local raceTrackGeographicMapCellTypes = ::RaceTrackGeographicMapCellTypes.getInstance_0();
        this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE;
        this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE;
        this.TOP_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE;
        this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE;
        this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE;
        this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE;
        this.START_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE;
        this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
        return this;
    }
    

    function getStartType_0() {
        return this.START_LINE_ROAD_CELL_TYPE.getType_0();
    }
    

    function getEndType_0() {
        return this.FINISH_LINE_ROAD_CELL_TYPE.getType_0();
    }
    

    function getEmptyType_0() {
        return this.EMPTY_CELL_TYPE.getType_0();
    }
    

    function isPath_1(cellType) {
        if (((cellType != this.EMPTY_CELL_TYPE) && (cellType != this.EASY_CELL_TYPE))) {
            return true;
        }
        return false;
    }
}



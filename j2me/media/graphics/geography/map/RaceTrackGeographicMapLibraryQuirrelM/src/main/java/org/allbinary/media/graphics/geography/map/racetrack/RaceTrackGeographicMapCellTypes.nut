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

::RaceTrackGeographicMapCellTypes <- class(::JObject) {
    static jclassname = "RaceTrackGeographicMapCellTypes";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    static jclinitstate = [0, "RaceTrackGeographicMapCellTypes"];
    BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = null;
    BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = null;
    TOP_LEFT_TURN_ROAD_CELL_TYPE = null;
    TOP_RIGHT_TURN_ROAD_CELL_TYPE = null;
    HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = null;
    VERTICAL_STRAIGHT_ROAD_CELL_TYPE = null;
    START_LINE_ROAD_CELL_TYPE = null;
    DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = null;

    function initFields_RaceTrackGeographicMapCellTypes() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::RaceTrackGeographicMapCellTypes.jclinitstate[0] != 3) {
            ::jclinit(::RaceTrackGeographicMapCellTypes);
            if (!("RaceTrackGeographicMapCellTypes.instance" in ::jstatic)) {
                ::jstatic["RaceTrackGeographicMapCellTypes.instance"] <- null;
                ::jstatic["RaceTrackGeographicMapCellTypes.instance"] <- ::RaceTrackGeographicMapCellTypes().jinit_RaceTrackGeographicMapCellTypes_0();
            }
        }
        return ::jstatic["RaceTrackGeographicMapCellTypes.instance"];
    }
    function staticSet_instance(value) {
        if (::RaceTrackGeographicMapCellTypes.jclinitstate[0] != 3) ::jclinit(::RaceTrackGeographicMapCellTypes);
        ::jstatic["RaceTrackGeographicMapCellTypes.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RaceTrackGeographicMapCellTypes, ["instance"]);
    }
    

    function getInstance_0() {
        return ::RaceTrackGeographicMapCellTypes.staticGet_instance();
    }
    

    function jinit_RaceTrackGeographicMapCellTypes_0() {
        if (::RaceTrackGeographicMapCellTypes.jclinitstate[0] != 3) ::jclinit(::RaceTrackGeographicMapCellTypes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RaceTrackGeographicMapCellTypes();
        this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Bottom Left Turn", 1, 1, 0);
        this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Bottom Right Turn", 2, 1, 0);
        this.TOP_LEFT_TURN_ROAD_CELL_TYPE = ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Top Left Turn", 3, 1, 0);
        this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Top Right Turne", 4, 1, 0);
        this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Horizontal Straight", 5, 1, 0);
        this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Vertical Straight", 6, 1, 0);
        this.START_LINE_ROAD_CELL_TYPE = ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Start Line", 7, 1, 0);
        this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Finish Line", 8, 1, 0);
        return this;
    }
}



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
    static jclinitstate = [0, "EmptyRaceRaceTrackGeographicMapCellTypeFactory"];

    function initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory() {
    }
    function staticGet_instanceC() {
        if (::EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::EmptyRaceRaceTrackGeographicMapCellTypeFactory);
            if (!("EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC" in ::jstatic)) {
                ::jstatic["EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC"] <- null;
                ::jstatic["EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC"] <- ::EmptyRaceRaceTrackGeographicMapCellTypeFactory().jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0();
            }
        }
        return ::jstatic["EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclinitstate[0] != 3) ::jclinit(::EmptyRaceRaceTrackGeographicMapCellTypeFactory);
        ::jstatic["EmptyRaceRaceTrackGeographicMapCellTypeFactory.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::EmptyRaceRaceTrackGeographicMapCellTypeFactory, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::EmptyRaceRaceTrackGeographicMapCellTypeFactory.staticGet_instanceC();
    }
    

    function jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory_0() {
        if (::EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclinitstate[0] != 3) ::jclinit(::EmptyRaceRaceTrackGeographicMapCellTypeFactory);
        ::RaceTrackGeographicMapCellTypeFactory.jinit_RaceTrackGeographicMapCellTypeFactory_0.call(this);
        this.initFields_EmptyRaceRaceTrackGeographicMapCellTypeFactory();
        local commonStrings = ::CommonStrings.getInstance_0();
        this.EMPTY_CELL_TYPE = ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4(commonStrings.EMPTY, 0, ::PathFindingNodeCostInfoData.getInstance_0().MAX_NODE_COST, 1);
        this.EASY_CELL_TYPE = ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4("Easy", 19, 1, 0);
        this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
        return this;
    }
}



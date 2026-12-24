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

::NormalRaceTrackGeographicMapCellTypeFactory <- class(::RaceTrackGeographicMapCellTypeFactory) {
    static jclassname = "NormalRaceTrackGeographicMapCellTypeFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    static jclinitstate = [0, "NormalRaceTrackGeographicMapCellTypeFactory"];

    function initFields_NormalRaceTrackGeographicMapCellTypeFactory() {
    }
    function staticGet_instanceC() {
        if (::NormalRaceTrackGeographicMapCellTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::NormalRaceTrackGeographicMapCellTypeFactory);
            if (!("NormalRaceTrackGeographicMapCellTypeFactory.instanceC" in ::jstatic)) {
                ::jstatic["NormalRaceTrackGeographicMapCellTypeFactory.instanceC"] <- null;
                ::jstatic["NormalRaceTrackGeographicMapCellTypeFactory.instanceC"] <- ::NormalRaceTrackGeographicMapCellTypeFactory().jinit_NormalRaceTrackGeographicMapCellTypeFactory_0();
            }
        }
        return ::jstatic["NormalRaceTrackGeographicMapCellTypeFactory.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::NormalRaceTrackGeographicMapCellTypeFactory.jclinitstate[0] != 3) ::jclinit(::NormalRaceTrackGeographicMapCellTypeFactory);
        ::jstatic["NormalRaceTrackGeographicMapCellTypeFactory.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NormalRaceTrackGeographicMapCellTypeFactory, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::NormalRaceTrackGeographicMapCellTypeFactory.staticGet_instanceC();
    }
    

    function jinit_NormalRaceTrackGeographicMapCellTypeFactory_0() {
        if (::NormalRaceTrackGeographicMapCellTypeFactory.jclinitstate[0] != 3) ::jclinit(::NormalRaceTrackGeographicMapCellTypeFactory);
        ::RaceTrackGeographicMapCellTypeFactory.jinit_RaceTrackGeographicMapCellTypeFactory_0.call(this);
        this.initFields_NormalRaceTrackGeographicMapCellTypeFactory();
        this.EMPTY_CELL_TYPE = ::EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance_0().EMPTY_CELL_TYPE;
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE;
        this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
        return this;
    }
}



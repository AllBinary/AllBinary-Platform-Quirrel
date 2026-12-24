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

::RaceTrackRoadsGeographicMapCellHistoryFactory <- class(::JObject) {
    static jclassname = "RaceTrackRoadsGeographicMapCellHistoryFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    static jclinitstate = [0, "RaceTrackRoadsGeographicMapCellHistoryFactory"];

    function initFields_RaceTrackRoadsGeographicMapCellHistoryFactory() {
    }
    function staticGet_geographicMapCellHistory() {
        if (::RaceTrackRoadsGeographicMapCellHistoryFactory.jclinitstate[0] != 3) {
            ::jclinit(::RaceTrackRoadsGeographicMapCellHistoryFactory);
            if (!("RaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory" in ::jstatic)) {
                ::jstatic["RaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory"] <- null;
                ::jstatic["RaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory"] <- ::GeographicMapCellHistory().jinit_GeographicMapCellHistory_0();
            }
        }
        return ::jstatic["RaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory"];
    }
    function staticSet_geographicMapCellHistory(value) {
        if (::RaceTrackRoadsGeographicMapCellHistoryFactory.jclinitstate[0] != 3) ::jclinit(::RaceTrackRoadsGeographicMapCellHistoryFactory);
        ::jstatic["RaceTrackRoadsGeographicMapCellHistoryFactory.geographicMapCellHistory"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RaceTrackRoadsGeographicMapCellHistoryFactory, ["geographicMapCellHistory"]);
    }
    

    function jinit_RaceTrackRoadsGeographicMapCellHistoryFactory_0() {
        if (::RaceTrackRoadsGeographicMapCellHistoryFactory.jclinitstate[0] != 3) ::jclinit(::RaceTrackRoadsGeographicMapCellHistoryFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RaceTrackRoadsGeographicMapCellHistoryFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::RaceTrackRoadsGeographicMapCellHistoryFactory.staticGet_geographicMapCellHistory();
    }
}



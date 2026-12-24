/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::NullRaceTrackGeographicMap <- class(::JObject) {
    static jclassname = "NullRaceTrackGeographicMap";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " RaceTrackGeographicMapInterface ";
    static jclinitstate = [0, "NullRaceTrackGeographicMap"];

    function initFields_NullRaceTrackGeographicMap() {
    }

    function jinit_NullRaceTrackGeographicMap_0() {
        if (::NullRaceTrackGeographicMap.jclinitstate[0] != 3) ::jclinit(::NullRaceTrackGeographicMap);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullRaceTrackGeographicMap();
        return this;
    }
    function staticGet_NULL_RACE_TRACK_GEOGRAPHIC_MAP() {
        if (::NullRaceTrackGeographicMap.jclinitstate[0] != 3) {
            ::jclinit(::NullRaceTrackGeographicMap);
            if (!("NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP" in ::jstatic)) {
                ::jstatic["NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP"] <- null;
                ::jstatic["NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP"] <- ::NullRaceTrackGeographicMap().jinit_NullRaceTrackGeographicMap_0();
            }
        }
        return ::jstatic["NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP"];
    }
    function staticSet_NULL_RACE_TRACK_GEOGRAPHIC_MAP(value) {
        if (::NullRaceTrackGeographicMap.jclinitstate[0] != 3) ::jclinit(::NullRaceTrackGeographicMap);
        ::jstatic["NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullRaceTrackGeographicMap, ["NULL_RACE_TRACK_GEOGRAPHIC_MAP"]);
    }
    

    function getId_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getName_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function reset_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getAllBinaryTiledLayer_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCellPositionsAt_3(layer, currentCellPositionArray, cellPositionArray) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCellPositionAtXY_2(x, y) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCellPositionAtXYNoThrow_2(x, y) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCellTypeFromMapCellTypeInt_1(cellTypeId) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCellTypeAtXY_2(x, y) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCellTypeAt_1(geographicMapCellPosition) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getGeographicMapCellPositionFactory_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getGeographicMapCellPositionFactoryInterface_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getForegroundBasicColor_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getBackgroundBasicColor_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getRaceTrackInfo_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setRaceTrackInfo_1(aRaceTrackInfo) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getRaceTrackData_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setRaceTrackData_1(raceTrackData) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



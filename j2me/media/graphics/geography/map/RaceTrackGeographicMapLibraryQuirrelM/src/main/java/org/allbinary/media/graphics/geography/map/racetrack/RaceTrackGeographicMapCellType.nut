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

::RaceTrackGeographicMapCellType <- class(::GeographicMapCellType) {
    static jclassname = "RaceTrackGeographicMapCellType";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    name = null;
    travelCost = 0;

    function initFields_RaceTrackGeographicMapCellType() {
        ;
        ;
    }
    

    function jinit_RaceTrackGeographicMapCellType_4(name, type_, travelCost, reset) {
        ::GeographicMapCellType.jinit_GeographicMapCellType_2.call(this, type_, reset);
        this.initFields_RaceTrackGeographicMapCellType();
        this.name = name;
        this.travelCost = travelCost;
        return this;
    }
    

    function getTravelCost_0() {
        return this.travelCost;
    }
}



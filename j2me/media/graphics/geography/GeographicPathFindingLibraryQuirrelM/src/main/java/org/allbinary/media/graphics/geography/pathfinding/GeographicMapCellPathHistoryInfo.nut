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
// package org.allbinary.media.graphics.geography.pathfinding

::GeographicMapCellPathHistoryInfo <- class(::JObject) {
    static jclassname = "GeographicMapCellPathHistoryInfo";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " ";
    previousGeographicMapCellPosition = null;
    previousOnPathGeographicMapCellPosition = null;
    nextUnvisitedOnPathGeographicMapCellPosition = null;
    nextOnPathGeographicMapCellPosition = null;
    nextChosenOnPathGeographicMapCellPosition = null;

    function initFields_GeographicMapCellPathHistoryInfo() {
        this.previousGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        this.previousOnPathGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        this.nextUnvisitedOnPathGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        this.nextOnPathGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        this.nextChosenOnPathGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
    }

    function jinit_GeographicMapCellPathHistoryInfo_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeographicMapCellPathHistoryInfo();
        return this;
    }
    

    function getPreviousGeographicMapCellPosition_0() {
        return this.previousGeographicMapCellPosition;
    }
    

    function setPreviousGeographicMapCellPosition_1(previousGeographicMapCellPosition) {
        this.previousGeographicMapCellPosition = previousGeographicMapCellPosition;
    }
    

    function getPreviousOnPathGeographicMapCellPosition_0() {
        return this.previousOnPathGeographicMapCellPosition;
    }
    

    function setPreviousOnPathGeographicMapCellPosition_1(previousOnPathGeographicMapCellPosition) {
        this.previousOnPathGeographicMapCellPosition = previousOnPathGeographicMapCellPosition;
    }
    

    function getNextUnvisitedOnPathGeographicMapCellPosition_0() {
        return this.nextUnvisitedOnPathGeographicMapCellPosition;
    }
    

    function setNextUnvisitedOnPathGeographicMapCellPosition_1(nextUnvisitedOnPathGeographicMapCellPosition) {
        this.nextUnvisitedOnPathGeographicMapCellPosition = nextUnvisitedOnPathGeographicMapCellPosition;
    }
    

    function getNextOnPathGeographicMapCellPosition_0() {
        return this.nextOnPathGeographicMapCellPosition;
    }
    

    function setNextOnPathGeographicMapCellPosition_1(nextOnPathGeographicMapCellPosition) {
        this.nextOnPathGeographicMapCellPosition = nextOnPathGeographicMapCellPosition;
    }
    

    function getNextChosenOnPathGeographicMapCellPosition_0() {
        return this.nextChosenOnPathGeographicMapCellPosition;
    }
    

    function setNextChosenOnPathGeographicMapCellPosition_1(nextChosenOnPathGeographicMapCellPosition) {
        this.nextChosenOnPathGeographicMapCellPosition = nextChosenOnPathGeographicMapCellPosition;
    }
}



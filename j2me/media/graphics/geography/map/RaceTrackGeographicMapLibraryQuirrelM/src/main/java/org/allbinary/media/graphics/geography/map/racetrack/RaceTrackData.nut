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

::RaceTrackData <- class(::JObject) {
    static jclassname = "RaceTrackData";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    tileSetImage = null;
    miniTileSetImage = null;
    cellWidth = 0;
    cellHeight = 0;
    miniCellWidth = 0;
    miniCellHeight = 0;
    mapArray = null;
    cellTypeIdToGeographicMapCellTypeArray = null;
    NO_OVER_PASSES_ARRAY = null;
    overPassGeographicMapCellPositionArray = null;
    id = null;

    function initFields_RaceTrackData() {
        this.tileSetImage = ::NullImage.staticGet_NULL_IMAGE();
        this.miniTileSetImage = ::NullImage.staticGet_NULL_IMAGE();
        this.cellWidth = 0;
        this.cellHeight = 0;
        this.miniCellWidth = 0;
        this.miniCellHeight = 0;
        this.mapArray = ::NullUtil.getInstance_0().NULL_INT_ARRAY_ARRAY;
        this.cellTypeIdToGeographicMapCellTypeArray = ::NullUtil.getInstance_0().NULL_INT_ARRAY;
        this.NO_OVER_PASSES_ARRAY = ::jnewarray(0, null);
        this.overPassGeographicMapCellPositionArray = this.NO_OVER_PASSES_ARRAY;
        ;
    }
    

    function jinit_RaceTrackData_7(id, cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RaceTrackData();
        this.id = id;
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
        this.miniCellWidth = miniCellWidth;
        this.miniCellHeight = miniCellHeight;
        this.mapArray = mapArray;
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray;
        return this;
    }
    

    function setMapArray_1(mapArray) {
        this.mapArray = mapArray;
    }
    

    function getMapArray_0() {
        return this.mapArray;
    }
    

    function setCellTypeIdToGeographicMapCellTypeArray_1(cellTypeIdToGeographicMapCellTypeArray) {
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray;
    }
    

    function getCellTypeIdToGeographicMapCellTypeArray_0() {
        return this.cellTypeIdToGeographicMapCellTypeArray;
    }
    

    function setCellWidth_1(cellWidth) {
        this.cellWidth = cellWidth;
    }
    

    function getCellWidth_0() {
        return this.cellWidth;
    }
    

    function setCellHeight_1(cellHeight) {
        this.cellHeight = cellHeight;
    }
    

    function getCellHeight_0() {
        return this.cellHeight;
    }
    

    function getOverPassGeographicMapCellPositionArray_0() {
        return this.overPassGeographicMapCellPositionArray;
    }
    

    function setOverPassGeographicMapCellPositionArray_1(overPassGeographicMapCellPositionArray) {
        this.overPassGeographicMapCellPositionArray = overPassGeographicMapCellPositionArray;
    }
    

    function getTileSetImage_0() {
        return this.tileSetImage;
    }
    

    function setTileSetImage_1(tileSetImage) {
        this.tileSetImage = tileSetImage;
    }
    

    function getMiniTileSetImage_0() {
        return this.miniTileSetImage;
    }
    

    function setMiniTileSetImage_1(miniTileSetImage) {
        this.miniTileSetImage = miniTileSetImage;
    }
    

    function getMiniCellWidth_0() {
        return this.miniCellWidth;
    }
    

    function setMiniCellWidth_1(miniCellWidth) {
        this.miniCellWidth = miniCellWidth;
    }
    

    function getMiniCellHeight_0() {
        return this.miniCellHeight;
    }
    

    function setMiniCellHeight_1(miniCellHeight) {
        this.miniCellHeight = miniCellHeight;
    }
    

    function setId_1(id) {
        this.id = id;
    }
    

    function getId_0() {
        return this.id;
    }
}



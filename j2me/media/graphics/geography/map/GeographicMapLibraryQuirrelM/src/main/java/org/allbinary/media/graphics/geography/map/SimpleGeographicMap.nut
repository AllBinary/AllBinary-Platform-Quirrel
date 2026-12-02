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
// package org.allbinary.media.graphics.geography.map

::SimpleGeographicMap <- class(::JObject) {
    static jclassname = "SimpleGeographicMap";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    commonStrings = null;
    id = null;
    name = null;
    cellTypeIdToGeographicMapCellType = null;
    tiledLayer = null;
    foregroundBasicColor = null;
    backgroundBasicColor = null;
    geographicMapCellTypeFactory = null;

    function initFields_SimpleGeographicMap() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
        ;
        this.foregroundBasicColor = ::BasicColorFactory.getInstance_0().NULL_COLOR;
        this.backgroundBasicColor = ::BasicColorFactory.getInstance_0().NULL_COLOR;
        this.geographicMapCellTypeFactory = ::GeographicMapCellTypeFactory.getInstance_0();
    }
    

    function jinit_SimpleGeographicMap_6(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SimpleGeographicMap();
        this.id = id;
        this.name = name;
        this.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType;
        this.tiledLayer = tiledLayer;
        this.setBackgroundBasicColor_1(backgroundBasicColor);
        this.setForegroundBasicColor_1(foregroundBasicColor);
        return this;
    }
    

    function getId_0() {
        return this.id;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function reset_0() {
    }
    

    function getAllBinaryTiledLayer_0() {
        return this.tiledLayer;
    }
    

    function getCellTypeAt_1(cellPosition) {
        local i_column = cellPosition.getColumn_0();
        local i_row = cellPosition.getRow_0();
        local cellTypeId = this.tiledLayer.getCell_2(i_column, i_row);
        if ((cellTypeId < 0)) {
            cellTypeId = this.tiledLayer.getAnimatedTile_1(cellTypeId);
        }
        return this.geographicMapCellTypeFactory.get_1(this.cellTypeIdToGeographicMapCellType[cellTypeId]);
    }
    

    function getCellTypeFromMapCellTypeInt_1(cellTypeId) {
        return this.cellTypeIdToGeographicMapCellType[cellTypeId];
    }
    

    function getForegroundBasicColor_0() {
        return this.foregroundBasicColor;
    }
    

    function setForegroundBasicColor_1(foregroundBasicColor) {
        this.foregroundBasicColor = foregroundBasicColor;
    }
    

    function getBackgroundBasicColor_0() {
        return this.backgroundBasicColor;
    }
    

    function setBackgroundBasicColor_1(backgroundBasicColor) {
        this.backgroundBasicColor = backgroundBasicColor;
    }
}



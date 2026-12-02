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

::GeographicMapCellPositionTracking <- class(::JObject) {
    static jclassname = "GeographicMapCellPositionTracking";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    currentGeographicMapCellPosition = null;
    previousGeographicMapCellPosition = null;
    newGeographicMapCellPosition = null;
    currentCellType = null;

    function initFields_GeographicMapCellPositionTracking() {
        this.currentGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        this.previousGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        this.newGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        this.currentCellType = ::GeographicMapCellType.staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE();
    }
    

    function jinit_GeographicMapCellPositionTracking_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeographicMapCellPositionTracking();
        return this;
    }
    

    function getCurrentOverCellType_1(geographicMap) {
        local geographicMapCellPosition = this.currentGeographicMapCellPosition;
        if ((geographicMapCellPosition != this.previousGeographicMapCellPosition)) {
            this.currentCellType = geographicMap.getCellTypeAt_1(geographicMapCellPosition);
        }
        return this.currentCellType;
    }
    

    function updateStart_2(gameCanvasInterface, layer) {
        if ((gameCanvasInterface != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            local geographicMapCompositeInterface = gameCanvasInterface.getLayerManager_0();
            local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            this.newGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY_2(::jint(layer.getXP_0() + layer.getHalfWidth_0()), ::jint(layer.getYP_0() + layer.getHalfHeight_0()));
            if ((this.newGeographicMapCellPosition != this.currentGeographicMapCellPosition)) {
                this.currentGeographicMapCellPosition = this.newGeographicMapCellPosition;
                return true;
            }
        }
        return false;
    }
    

    function updateEnd_0() {
        if ((this.currentGeographicMapCellPosition != this.previousGeographicMapCellPosition)) {
            this.previousGeographicMapCellPosition = this.currentGeographicMapCellPosition;
            return true;
        }
        return false;
    }
    

    function getPreviousGeographicMapCellPosition_0() {
        return this.previousGeographicMapCellPosition;
    }
    

    function getCurrentGeographicMapCellPosition_0() {
        return this.currentGeographicMapCellPosition;
    }
}



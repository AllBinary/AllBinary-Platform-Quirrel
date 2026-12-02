/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

::CustomMapGenerator <- class(::CustomMapGeneratorBase) {
    static jclassname = "CustomMapGenerator";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    customMapArray = null;
    raceTrackGeographicMap = null;
    geographicMapCellTypeFactory = null;
    dropCellPositionHistory = null;

    function initFields_CustomMapGenerator() {
        ;
        ;
        ;
        this.dropCellPositionHistory = ::DropCellPositionHistory.getInstance_0();
    }
    

    function jinit_CustomMapGenerator_1(raceTrackGeographicMap) {
        ::CustomMapGeneratorBase.jinit_CustomMapGeneratorBase_0.call(this);
        this.initFields_CustomMapGenerator();
        this.raceTrackGeographicMap = raceTrackGeographicMap;
        this.geographicMapCellTypeFactory = this.raceTrackGeographicMap.getGeographicMapCellTypeFactory_0();
        local mapArray = raceTrackGeographicMap.getRaceTrackData_0().getMapArray_0();
        local size2 = mapArray[0].len();
        this.customMapArray = ::jnewarray2(mapArray.len(), size2, 0);
        if (((mapArray.len() != this.customMapArray.len()) || (mapArray[0].len() != this.customMapArray[0].len()))) {
            throw ::Exception().jinit_Exception_1("Array Incorrect");
        }
        return this;
    }
    

    function copyMapIntoCustomMap_0() {
        local mapArray = this.raceTrackGeographicMap.getRaceTrackData_0().getMapArray_0();
        local startIndex2 = ::jint(mapArray[0].len() - 1);
        for (local index = ::jint(mapArray.len() - 1); (index >= 0); index--) {
            for (local index2 = startIndex2; (index2 >= 0); index2--) {
                this.customMapArray[index][index2] = this.getCustomType_3(index2, index, mapArray[index][index2]);
            }
        }
    }
    

    function getCustomType_3(column, row, currentType) {
        local emptyType = this.geographicMapCellTypeFactory.getEmptyType_0();
        local geographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory_0();
        local cellPosition = geographicMapCellPositionFactory.getAt_2(column, row);
        if (this.dropCellPositionHistory.isCellPositionWithDrop_1(cellPosition)) {
            local layer = this.dropCellPositionHistory.getLayerInterface_1(cellPosition);
            if ((layer == ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER())) {
                return emptyType;
            }
            local rtsLayer = layer;
            if (!((rtsLayer.getType_0() == ::WaypointLayer.getStaticType_0()))) {
                return emptyType;
            }
        }
        return currentType;
    }
    

    function getCustomMapArray_0() {
        return this.customMapArray;
    }
}



/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

::GeographicMapTopViewLayerBehavior <- class(::TopViewGameLayerBehavior) {
    static jclassname = "GeographicMapTopViewLayerBehavior";
    static jpackage = "org.allbinary.game.behavior.topview";
    static jinterfaces = " ";

    function initFields_GeographicMapTopViewLayerBehavior() {
    }
    

    function jinit_GeographicMapTopViewLayerBehavior_1(maxGravityActionIndex) {
        ::TopViewGameLayerBehavior.jinit_TopViewGameLayerBehavior_1.call(this, maxGravityActionIndex);
        this.initFields_GeographicMapTopViewLayerBehavior();
        return this;
    }
    

    function getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
    }
    

    function getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer) {
        return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
    }
    

    function getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer) {
        return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
    }
    

    function gravity_4(velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
    }
    

    function left_4(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
    }
    

    function move_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        return false;
    }
    

    function moveAndLand_7(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y) {
    }
    

    function right_4(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
    }
    

    function hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray) {
        local size = geographicMapInterfaceArray.len();
        local basicTopViewGeographicMapCellTypeFactory = null;
        for (local index = 0; (index < size); index++) {
            basicTopViewGeographicMapCellTypeFactory = geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory_0();
            if (basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType_1(geographicMapCellTypeArray[index])) {
                return true;
            }
        }
        return false;
    }
    

    function isOffMap_2(geographicMapInterfaceArray, geographicMapCellTypeArray) {
        local size = geographicMapInterfaceArray.len();
        local basicTopViewGeographicMapCellTypeFactory = null;
        for (local index = 0; (index < size); index++) {
            basicTopViewGeographicMapCellTypeFactory = geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory_0();
            if (basicTopViewGeographicMapCellTypeFactory.OFF_MAP_CELL_TYPE.isType_1(geographicMapCellTypeArray[index])) {
                return true;
            }
        }
        return false;
    }
}



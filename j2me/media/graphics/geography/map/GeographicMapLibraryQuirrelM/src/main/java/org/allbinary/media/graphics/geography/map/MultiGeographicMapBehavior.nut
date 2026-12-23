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
// package org.allbinary.media.graphics.geography.map

::MultiGeographicMapBehavior <- class(::JObject) {
    static jclassname = "MultiGeographicMapBehavior";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";

    function initFields_MultiGeographicMapBehavior() {
    }

    function jinit_MultiGeographicMapBehavior_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MultiGeographicMapBehavior();
        return this;
    }
    

    function getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
        local size = geographicMapInterfaceArray.len();
        local cellType = ::GeographicMapCellType.staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE();
        for (local index = size; ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            cellType = geographicMapInterfaceArray[index].getCellTypeAt_1(geographicMapCellPosition);
            geographicMapCellTypeArray[index] = cellType;
        }
        return geographicMapCellTypeArray;
    }
}



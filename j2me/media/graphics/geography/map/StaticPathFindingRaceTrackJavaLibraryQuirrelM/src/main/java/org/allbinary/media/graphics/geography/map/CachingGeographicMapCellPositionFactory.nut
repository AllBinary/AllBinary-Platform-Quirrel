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

::CachingGeographicMapCellPositionFactory <- class(::BasicGeographicMapCellPositionFactory) {
    static jclassname = "CachingGeographicMapCellPositionFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";

    function initFields_CachingGeographicMapCellPositionFactory() {
    }
    

    function jinit_CachingGeographicMapCellPositionFactory_1(geographicMapInterface) {
        ::BasicGeographicMapCellPositionFactory.jinit_BasicGeographicMapCellPositionFactory_1.call(this, geographicMapInterface);
        this.initFields_CachingGeographicMapCellPositionFactory();
        return this;
    }
    

    function createInstance_4(i_column, i_row, width, height) {
        local hashtable = ::GeographicMapCellPositionFactory.getHashtable_0();
        local cellPositionKey = ::CellPosition.toStringColRow_2(i_column, i_row);
        local cellPositionCanBeNull = hashtable.get_1(cellPositionKey);
        if ((cellPositionCanBeNull == null)) {
            cellPositionCanBeNull = this.geographicMapCellPositionFactoryInterface.getInstance_7(this.geographicMapInterface, i_column, i_row, this.getColumns_0(), this.getRows_0(), width, height);
            this.geographicMapCellPositionArray[i_row][i_column] = cellPositionCanBeNull;
            hashtable.put_2(cellPositionKey, cellPositionCanBeNull);
        }
        return cellPositionCanBeNull;
    }
}



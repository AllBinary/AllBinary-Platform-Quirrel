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
// package org.allbinary.media.graphics.geography.map.drop

::AnyRandomDropCellPositionGenerator <- class(::BaseDropCellPositionGenerator) {
    static jclassname = "AnyRandomDropCellPositionGenerator";
    static jpackage = "org.allbinary.media.graphics.geography.map.drop";
    static jinterfaces = " ";
    list = null;
    geographicMapInterface = null;

    function initFields_AnyRandomDropCellPositionGenerator() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.geographicMapInterface = ::NullUtil.getInstance_0().NULL_OBJECT;
    }

    function jinit_AnyRandomDropCellPositionGenerator_0() {
        ::BaseDropCellPositionGenerator.jinit_BaseDropCellPositionGenerator_0.call(this);
        this.initFields_AnyRandomDropCellPositionGenerator();
        return this;
    }
    

    function update_2(allBinaryGameLayerManager, geographicMapInterface) {
        this.geographicMapInterface = geographicMapInterface;
        local basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0();
        local randomFactory = ::MyRandomFactory.getInstance_0();
        local tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        local total = ::jint(tiledLayer.getColumns_0() * tiledLayer.getRows_0());
        local randomColumn = 0;
        local randomRow = 0;
        local geographicMapCellPosition = null;
        for (local index = total; ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            randomColumn = randomFactory.getAbsoluteNextInt_1(tiledLayer.getColumns_0());
            randomRow = randomFactory.getAbsoluteNextInt_1(tiledLayer.getRows_0());
            geographicMapCellPosition = basicGeographicMapCellPositionFactory.getAt_2(randomColumn, randomRow);
            if (this.isDropAllowedAt_1(geographicMapCellPosition)) {
                this.list.add_1(geographicMapCellPosition);
            }
        }
    }
    

    function processTick_1(allBinaryLayerManager) {
    }
}



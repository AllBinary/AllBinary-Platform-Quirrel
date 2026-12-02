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

::NonPlayerTopViewCharacterBehavior <- class(::TopViewCharacterBehavior) {
    static jclassname = "NonPlayerTopViewCharacterBehavior";
    static jpackage = "org.allbinary.game.behavior.topview";
    static jinterfaces = " ";
    geographicMapBehavior = null;
    CLIFF = null;

    function initFields_NonPlayerTopViewCharacterBehavior() {
        this.geographicMapBehavior = ::MultiGeographicMapBehavior().jinit_MultiGeographicMapBehavior_0();
        this.CLIFF = ::BasicTerrainInfo().jinit_BasicTerrainInfo_1(::AngleFactory.getInstance_0().DOWN);
    }

    function jinit_NonPlayerTopViewCharacterBehavior_0() {
        ::TopViewCharacterBehavior.jinit_TopViewCharacterBehavior_0.call(this);
        this.initFields_NonPlayerTopViewCharacterBehavior();
        return this;
    }
    

    function terrainEvent_7(layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
        local maxColumns = geographicMapInterfaceArray[0].getAllBinaryTiledLayer_0().getColumns_0();
        if (((geographicMapCellPosition.getColumn_0() > 0) && (geographicMapCellPosition.getColumn_0() < maxColumns))) {
            local nextTerrainGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
            local geographicMapCellPositionFactory = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0();
            if ((direction == ::DirectionFactory.getInstance_0().LEFT)) {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(::jint(geographicMapCellPosition.getColumn_0() - 1), geographicMapCellPosition.getRow_0());
            } else if ((direction == ::DirectionFactory.getInstance_0().RIGHT)) {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(::jint(geographicMapCellPosition.getColumn_0() + 1), geographicMapCellPosition.getRow_0());
            }
            this.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition);
            local hasSolidBlock = this.hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                local terrainEvent = ::TerrainEventCircularStaticPool.getInstance_0().getNext_1(this.CLIFF);
                ::TerrainEventHandler.getInstance_1(layer).fireEvent_1(terrainEvent);
            }
        }
    }
    

    function terrainMove_4(layer, geographicMapInterfaceArray, x, y) {
        layer.moveDXY_2(x, y);
    }
}



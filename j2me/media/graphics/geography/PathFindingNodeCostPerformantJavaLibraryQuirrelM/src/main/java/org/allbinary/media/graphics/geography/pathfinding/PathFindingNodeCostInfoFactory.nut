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
// package org.allbinary.media.graphics.geography.pathfinding

::PathFindingNodeCostInfoFactory <- class(::PathFindingNodeCostInfoFactoryBase) {
    static jclassname = "PathFindingNodeCostInfoFactory";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " ";

    function initFields_PathFindingNodeCostInfoFactory() {
    }
    

    function jinit_PathFindingNodeCostInfoFactory_1(max) {
        ::PathFindingNodeCostInfoFactoryBase.jinit_PathFindingNodeCostInfoFactoryBase_0.call(this);
        this.initFields_PathFindingNodeCostInfoFactory();
        return this;
    }
    

    function create_5(geographicMapInterface, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
    }
    

    function getTotalCost_3(geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition) {
        local geographicMapCellType = geographicMapInterface.getCellTypeAt_1(comingFromGeographicMapCellPosition);
        local geographicMapCellType2 = geographicMapInterface.getCellTypeAt_1(geographicMapCellPosition);
        local raceTrackGeographicMapCellType = geographicMapCellType;
        local raceTrackGeographicMapCellType2 = geographicMapCellType2;
        return (raceTrackGeographicMapCellType.getTravelCost_0() + raceTrackGeographicMapCellType2.getTravelCost_0());
    }
}



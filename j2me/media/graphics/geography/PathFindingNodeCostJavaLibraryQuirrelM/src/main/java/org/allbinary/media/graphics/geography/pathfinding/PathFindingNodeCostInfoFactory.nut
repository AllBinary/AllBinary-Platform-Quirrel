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
    pathFindingNodeCostInfoAdjacencyList = null;

    function initFields_PathFindingNodeCostInfoFactory() {
        ;
    }
    

    function jinit_PathFindingNodeCostInfoFactory_1(max) {
        ::PathFindingNodeCostInfoFactoryBase.jinit_PathFindingNodeCostInfoFactoryBase_0.call(this);
        this.initFields_PathFindingNodeCostInfoFactory();
        this.pathFindingNodeCostInfoAdjacencyList = ::jnewarray2(max, max, null);
        return this;
    }
    

    function create_5(geographicMapInterface, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
        this.getInstance_4(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd);
    }
    

    function getInstance_4(goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
        local pathFindingNodeCostInfo = this.getInstance_2(goingToGeographicMapCellPosition, geographicMapCellPosition);
        if ((pathFindingNodeCostInfo == null)) {
            pathFindingNodeCostInfo = ::PathFindingNodeCostInfo().jinit_PathFindingNodeCostInfo_2(costFromStart, costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost_0();
            this.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId_0()][goingToGeographicMapCellPosition.getId_0()] = pathFindingNodeCostInfo;
        } else {
            pathFindingNodeCostInfo.setCostFromStart_1(costFromStart);
            pathFindingNodeCostInfo.setCostToEnd_1(costToEnd);
            pathFindingNodeCostInfo.setCalculatedTotalCost_0();
        }
        return pathFindingNodeCostInfo;
    }
    

    function getInstance_2(goingToFromGeographicMapCellPosition, geographicMapCellPosition) {
        return this.pathFindingNodeCostInfoAdjacencyList[geographicMapCellPosition.getId_0()][goingToFromGeographicMapCellPosition.getId_0()];
    }
    

    function getTotalCost_3(geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition) {
        return this.getInstance_2(comingFromGeographicMapCellPosition, geographicMapCellPosition).totalCostP;
    }
}



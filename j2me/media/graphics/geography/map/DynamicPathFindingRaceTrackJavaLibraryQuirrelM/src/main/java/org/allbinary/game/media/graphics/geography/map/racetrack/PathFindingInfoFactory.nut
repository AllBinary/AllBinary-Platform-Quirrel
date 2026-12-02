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
// package org.allbinary.game.media.graphics.geography.map.racetrack

::PathFindingInfoFactory <- class(::BasePathFindingInfoFactory) {
    static jclassname = "PathFindingInfoFactory";
    static jpackage = "org.allbinary.game.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    MAX_DIRECTIONS = 0;
    pathFindingInfo = null;
    basicGeographicMapGraph = null;
    basicGeographicMapPathFinder = null;
    pathFinderGraphVisitorFactoryInterface = null;

    function initFields_PathFindingInfoFactory() {
        this.MAX_DIRECTIONS = 4;
        ;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (!("PathFindingInfoFactory.instance" in ::jstatic)) {
            ::jstatic["PathFindingInfoFactory.instance"] <- null;
            ::jstatic["PathFindingInfoFactory.instance"] <- null;
        }
        return ::jstatic["PathFindingInfoFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["PathFindingInfoFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::PathFindingInfoFactory.staticGet_instance();
    }
    

    function initMax_1(max) {
        ::PathFindingInfoFactory.staticSet_instance(::PathFindingInfoFactory().jinit_PathFindingInfoFactory_2(::SimplePathFinderGraphVisitorFactory().jinit_SimplePathFinderGraphVisitorFactory_3(1, 1, ::Integer.staticGet_MAX_VALUE()), max));
    }
    

    function jinit_PathFindingInfoFactory_2(pathFinderGraphVisitorFactoryInterface, max) {
        ::BasePathFindingInfoFactory.jinit_BasePathFindingInfoFactory_0.call(this);
        this.initFields_PathFindingInfoFactory();
        local commonStrings = ::CommonStrings.getInstance_0();
        ::PreLogUtil.put_3("Using Dynamic Path Finding", this, commonStrings.GET_INSTANCE);
        this.basicGeographicMapPathFinder = ::BasicGeographicMapPathFinder().jinit_BasicGeographicMapPathFinder_1(max);
        this.pathFindingInfo = ::PathFindingInfo().jinit_PathFindingInfo_3(::PathFindingNodeCostInfoFactory().jinit_PathFindingNodeCostInfoFactory_1(max), ::BasicArrayListS().jinit_BasicArrayListS_1(1), ::BasicArrayListS().jinit_BasicArrayListS_1(1));
        this.basicGeographicMapGraph = ::BasicGeographicMapGraph().jinit_BasicGeographicMapGraph_1(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0());
        this.pathFinderGraphVisitorFactoryInterface = pathFinderGraphVisitorFactoryInterface;
        return this;
    }
    

    function getInstancePathFindingInfo_2(geographicMapInterface, mapArray) {
        local pathFindingInfo = ::PathFindingInfo().jinit_PathFindingInfo_3(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0(), ::BasicArrayListS().jinit_BasicArrayListS_1(1), ::BasicArrayListS().jinit_BasicArrayListS_1(1));
        ::RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0().init_0();
        this.init_3(geographicMapInterface, pathFindingInfo, mapArray);
        this.basicGeographicMapPathFinder.init_3(geographicMapInterface, this.basicGeographicMapGraph, this.pathFinderGraphVisitorFactoryInterface.getInstance_1(geographicMapInterface));
        pathFindingInfo.setPathFinder_1(this.basicGeographicMapPathFinder);
        return pathFindingInfo;
    }
    

    function init_3(geographicMapInterface, pathFindingInfo, mapArray) {
        ::BasePathFindingInfoFactory.init_3.call(this, geographicMapInterface, pathFindingInfo, mapArray);
        this.buildPathFindingNodes_3(geographicMapInterface, pathFindingInfo, mapArray);
    }
    

    function buildPathFindingNodesForCellPosition_4(geographicMapInterface, pathFindingInfo, mapArray, cellPosition) {
        local geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0();
        local cellTypeId = mapArray[cellPosition.getRow_0()][cellPosition.getColumn_0()];
        local geographicMapCellType = ::GeographicMapCellTypeFactory.getInstance_0().get_1(geographicMapInterface.getCellTypeFromMapCellTypeInt_1(cellTypeId));
        local raceTrackGeographicMapCellType = geographicMapCellType;
        local allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        local pathFindingNodeCostInfoFactoryInterface = pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0();
        local basicGeographicMapUtil = ::BasicGeographicMapUtil.getInstance_0();
        local row = 0;
        local column = 0;
        local goingToGeographicMapCellPosition = null;
        local costFromStart = 0;
        local costToEnd = 0;
        for (local index = 0; (index < this.MAX_DIRECTIONS); index++) {
            row = basicGeographicMapUtil.getBorderingRow_2(index, cellPosition);
            column = basicGeographicMapUtil.getBorderingColumn_2(index, cellPosition);
            if (((((row < allBinaryTiledLayer.getRows_0()) && (column < allBinaryTiledLayer.getColumns_0())) && (row >= 0)) && (column >= 0))) {
                goingToGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(column, row);
                costFromStart = raceTrackGeographicMapCellType.getTravelCost_0();
                costToEnd = costFromStart;
                pathFindingNodeCostInfoFactoryInterface.create_5(geographicMapInterface, goingToGeographicMapCellPosition, cellPosition, costFromStart, costToEnd);
            }
        }
    }
    

    function buildPathFindingNodes_3(geographicMapInterface, pathFindingInfo, mapArray) {
        local geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0();
        local allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        local totalColumns = allBinaryTiledLayer.getColumns_0();
        local totalRows = allBinaryTiledLayer.getRows_0();
        for (local column = 0; (column < totalColumns); column++) {
            for (local row = 0; (row < totalRows); row++) {
                this.buildPathFindingNodesForCellPosition_4(geographicMapInterface, pathFindingInfo, mapArray, geographicMapCellPositionFactory.getAt_2(column, row));
            }
        }
    }
}



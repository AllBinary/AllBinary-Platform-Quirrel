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

::PathFinderGraphHackVisitor <- class(::BasePathFinderGraphVisitor) {
    static jclassname = "PathFinderGraphHackVisitor";
    static jpackage = "org.allbinary.game.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_PathFinderGraphHackVisitor() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_PathFinderGraphHackVisitor_4(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight) {
        ::BasePathFinderGraphVisitor.jinit_BasePathFinderGraphVisitor_4.call(this, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight);
        this.initFields_PathFinderGraphHackVisitor();
        return this;
    }
    

    function visit_3(graph, startPathFindingNodeList, endPathFindingNodeList) {
        this.fixStart_2(graph, startPathFindingNodeList);
        this.fixEnd_2(graph, endPathFindingNodeList);
        this.fixOverPassEdges_1(graph);
    }
    

    function fixStart_2(graph, startPathFindingNodeList) {
        local geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory_0();
        local tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer_0();
        for (local index = ::jint(startPathFindingNodeList.size_0() - 1); (index >= 0); index--) {
            local startPathFindingNode = startPathFindingNodeList.get_1(index);
            local geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition;
            local column = geographicMapCellPosition.getColumn_0();
            local row = geographicMapCellPosition.getRow_0();
            local nextRow = ::jint(row + 1);
            if (tiledLayer.isOnTileLayer_2(column, nextRow)) {
                local geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt_2(column, nextRow);
                graph.removeEdge_2(geographicMapCellPosition, geographicMapCellPositionNeighbor);
            }
        }
    }
    

    function fixEnd_2(graph, endPathFindingNodeList) {
        local geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory_0();
        local tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer_0();
        for (local index = ::jint(endPathFindingNodeList.size_0() - 1); (index >= 0); index--) {
            local endPathFindingNode = endPathFindingNodeList.get_1(index);
            local geographicMapCellPosition = endPathFindingNode.geographicMapCellPosition;
            graph.addVertex_1(geographicMapCellPosition);
            local column = geographicMapCellPosition.getColumn_0();
            local row = geographicMapCellPosition.getRow_0();
            local nextRow = ::jint(row + 1);
            if (tiledLayer.isOnTileLayer_2(column, nextRow)) {
                local geographicMapCellPositionNeighbor = geographicMapCellPositionFactory.getAt_2(column, nextRow);
                graph.addEdge_2(geographicMapCellPosition, geographicMapCellPositionNeighbor);
            }
        }
    }
    

    function fixOverPassEdges_1(graph) {
        local geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory_0();
        local raceTrackGeographicMap = this.geographicMapInterface;
        local CellPositionArray = raceTrackGeographicMap.getRaceTrackData_0().getOverPassGeographicMapCellPositionArray_0();
        for (local index = ::jint(CellPositionArray.len() - 1); (index >= 0); index--) {
            local overPassGeographicMapCellPosition = CellPositionArray[index];
            this.logUtil.putF_3(((("Fixing Over Pass: " + ::jstr(overPassGeographicMapCellPosition.getColumn_0())) + ", ") + ::jstr(overPassGeographicMapCellPosition.getRow_0())), this, "fixOverPassEdges");
            local underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(overPassGeographicMapCellPosition.getColumn_0(), overPassGeographicMapCellPosition.getRow_0());
            local rightUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(::jint(overPassGeographicMapCellPosition.getColumn_0() + 1), overPassGeographicMapCellPosition.getRow_0());
            local leftUnderPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(::jint(overPassGeographicMapCellPosition.getColumn_0() - 1), overPassGeographicMapCellPosition.getRow_0());
            graph.removeEdge_2(underPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition);
            graph.removeEdge_2(underPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition);
            graph.addVertex_1(overPassGeographicMapCellPosition);
            graph.addEdge_2(overPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition);
            graph.addEdge_2(overPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition);
        }
    }
    

    function fixPath_3(startPathFindingNodeList, endPathFindingNodeList, pathList) {
        for (local index = ::jint(startPathFindingNodeList.size_0() - 1); (index >= 0); index--) {
            local endPathFindingNode = endPathFindingNodeList.get_1(index);
            local startPathFindingNode = startPathFindingNodeList.get_1(index);
            if (::BasicGeographicMapUtil.getInstance_0().isSameCellPosition_2(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)) {
                if (pathList.remove_1(endPathFindingNode.geographicMapCellPosition)) {
                    pathList.remove_1(startPathFindingNode.geographicMapCellPosition);
                    pathList.addAt_2(0, startPathFindingNode.geographicMapCellPosition);
                }
            }
        }
        this.removeOverPassEdges_1(pathList);
    }
    

    function removeOverPassEdges_1(pathList) {
        local geographicMapCellPositionFactory = this.geographicMapInterface.getGeographicMapCellPositionFactory_0();
        local raceTrackGeographicMap = this.geographicMapInterface;
        local CellPositionArray = raceTrackGeographicMap.getRaceTrackData_0().getOverPassGeographicMapCellPositionArray_0();
        for (local index = ::jint(CellPositionArray.len() - 1); (index >= 0); index--) {
            local overPassGeographicMapCellPosition = CellPositionArray[index];
            local underPassGeographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(overPassGeographicMapCellPosition.getColumn_0(), overPassGeographicMapCellPosition.getRow_0());
            local indexOf = ::jcall(pathList, "indexOf_1", overPassGeographicMapCellPosition);
            if ((indexOf != ::jint(-1))) {
                pathList.set_2(indexOf, underPassGeographicMapCellPosition);
            }
        }
    }
    

    function isValid_1(graphPath) {
        if ((((graphPath.getEdgeList_0().size_0() > this.edgeMinimum) && (graphPath.getWeight_0() < this.maxPathWeight)) && (graphPath.getWeight_0() > this.minPathWeight))) {
            return true;
        } else {
            return false;
        }
    }
}



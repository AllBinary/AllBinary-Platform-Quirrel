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
// package org.allbinary.media.graphics.geography.pathfinding

::PathFinder <- class(::GeographicPathFinderBase) {
    static jclassname = "PathFinder";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " ";
    logUtil = null;
    basicArrayListUtil = null;
    mathUtil = null;
    openPriorityQueue = null;
    closedSet = null;
    geographicMapInterface = null;
    costArray = null;

    function initFields_PathFinder() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicArrayListUtil = ::BasicArrayListUtil.getInstance_0();
        this.mathUtil = ::MathUtil.getInstance_0();
        this.openPriorityQueue = ::ABPriorityQueue().jinit_ABPriorityQueue_0();
        this.closedSet = ::ABHashSet().jinit_ABHashSet_0();
        this.geographicMapInterface = ::NullUtil.getInstance_0().NULL_OBJECT;
        this.costArray = ::PathFindingNodeCost.staticGet_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY();
    }

    function jinit_PathFinder_0() {
        ::GeographicPathFinderBase.jinit_GeographicPathFinderBase_0.call(this);
        this.initFields_PathFinder();
        return this;
    }
    

    function init_1(geographicMapInterface) {
        this.geographicMapInterface = geographicMapInterface;
        local tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        this.costArray = ::jnewarray2(tiledLayer.getColumns_0(), tiledLayer.getRows_0(), null);
        local basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0();
        local node = null;
        local sizeX = this.costArray.len();
        local sizeY = this.costArray[0].len();
        for (local column = 0; (column < sizeX); column++) {
            for (local row = 0; (row < sizeY); row++) {
                local geographicMapCellType = geographicMapInterface.getCellTypeAt_1(basicGeographicMapCellPositionFactory.getAt_2(column, row));
                local raceTrackGeographicMapCellType = geographicMapCellType;
                node = ::PathFindingNodeCost().jinit_PathFindingNodeCost_3(::NullUtil.getInstance_0().NULL_OBJECT, basicGeographicMapCellPositionFactory.getAt_2(column, row), ::PathFindingNodeCostInfo().jinit_PathFindingNodeCostInfo_2(raceTrackGeographicMapCellType.getTravelCost_0(), ::jint(-1)));
                this.costArray[column][row] = node;
            }
        }
    }
    

    function searchTotalPath_3(startPathFindingNodeList, endPathFindingNodeList, totalPaths) {
        try {
            return this.search_2(startPathFindingNodeList.get_1(0), endPathFindingNodeList.get_1(0));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "search", e);
            return this.basicArrayListUtil.getImmutableInstance_0();
            } else {
                throw jcaught0;
            }
        }
    }
    

    function searchTotalPathN_4(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState) {
        if ((multipassState.step == 0)) {
            multipassState.step += (multipassState.step != 2147483647 ? 1 : -4294967295);
        } else if ((multipassState.step == 1)) {
            this.searchStart_3(startPathFindingNodeList.get_1(0), endPathFindingNodeList.get_1(0), multipassState);
        } else if ((multipassState.step == 2)) {
            return this.searchN_3(startPathFindingNodeList.get_1(0), endPathFindingNodeList.get_1(0), multipassState);
        }
        return this.basicArrayListUtil.getImmutableInstance_0();
    }
    

    function search_2(startPathFindingNode, endPathFindingNode) {
        local list = this.findPath_2(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition);
        local pathList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        pathList.add_1(list);
        return pathList;
    }
    

    function searchStart_3(startPathFindingNode, endPathFindingNode, multipassState) {
        this.findPathStart_3(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState);
    }
    

    function searchN_3(startPathFindingNode, endPathFindingNode, multipassState) {
        local list = this.findPathEnd_3(startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState);
        if ((list == null)) {
            return this.basicArrayListUtil.getImmutableInstance_0();
        }
        local pathList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        pathList.add_1(list);
        multipassState.iteration = 0;
        multipassState.step = 0;
        return pathList;
    }
    

    function findPath_2(start, target) {
        this.openPriorityQueue.clear_0();
        this.closedSet.clear_0();
        local discoveryCalculation = 0;
        local node = null;
        local targetColumn = target.getColumn_0();
        local targetRow = target.getRow_0();
        local sizeX = this.costArray.len();
        local sizeY = this.costArray[0].len();
        for (local column = 0; (column < sizeX); column++) {
            for (local row = 0; (row < sizeY); row++) {
                discoveryCalculation = (this.mathUtil.abs_1(::jint(column - targetColumn)) + this.mathUtil.abs_1(::jint(row - targetRow)));
                node = this.costArray[column][row];
                node.pathFindingNodeCostInfoP.totalCostP = 0;
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation;
            }
        }
        local startNode = this.costArray[start.getColumn_0()][start.getRow_0()];
        this.openPriorityQueue.add_1(startNode);
        local geographicMapInterface = this.geographicMapInterface;
        local basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0();
        local allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        local targetNode = this.costArray[target.getColumn_0()][target.getRow_0()];
        local current = null;
        do {
            current = this.openPriorityQueue.poll_0();
            this.closedSet.add_1(current);
            if (::jcall(current, "equals_1", targetNode)) {
                return this.extractPath_2(start, current);
            }
            local neighbor = null;
            local neighborInfo = null;
            local calculatedCost = 0;
            for (local column = ::jint(current.geographicMapCellPosition.getColumn_0() - 1); (column < ::jint(current.geographicMapCellPosition.getColumn_0() + 2)); column++) {
                for (local row = ::jint(current.geographicMapCellPosition.getRow_0() - 1); (row < ::jint(current.geographicMapCellPosition.getRow_0() + 2)); row++) {
                    if ((((((column > 0) && (row > 0)) && (column < allBinaryTiledLayer.getColumns_0())) && (row < allBinaryTiledLayer.getRows_0())) && geographicMapInterface.isOnMap_1(basicGeographicMapCellPositionFactory.getAt_2(column, row)))) {
                        neighbor = this.costArray[column][row];
                        if (::jcall(this.closedSet, "contains_1", neighbor)) {
                            continue;
                        }
                        neighborInfo = neighbor.pathFindingNodeCostInfoP;
                        calculatedCost = ((neighborInfo.costToEndP + neighborInfo.costFromStartP) + current.pathFindingNodeCostInfoP.totalCostP);
                        if (((calculatedCost < neighborInfo.totalCostP) || !::jcall(this.openPriorityQueue, "contains_1", neighbor))) {
                            neighborInfo.totalCostP = calculatedCost;
                            neighbor.parent = current;
                            if (!::jcall(this.openPriorityQueue, "contains_1", neighbor)) {
                                if (geographicMapInterface.isOfFourDirections_2(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)) {
                                    this.openPriorityQueue.add_1(neighbor);
                                }
                            }
                        }
                    }
                }
            }
        } while (!::jcall(this.openPriorityQueue, "isEmpty_0"));
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function findPathStart_3(start, target, multipassState) {
        this.openPriorityQueue.clear_0();
        this.closedSet.clear_0();
        local discoveryCalculation = 0;
        local node = null;
        local targetColumn = target.getColumn_0();
        local targetRow = target.getRow_0();
        local sizeX = this.costArray.len();
        local sizeY = this.costArray[0].len();
        for (local column = 0; (column < sizeX); column++) {
            for (local row = 0; (row < sizeY); row++) {
                discoveryCalculation = (this.mathUtil.abs_1(::jint(column - targetColumn)) + this.mathUtil.abs_1(::jint(row - targetRow)));
                node = this.costArray[column][row];
                node.pathFindingNodeCostInfoP.totalCostP = 0;
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation;
            }
        }
        local startNode = this.costArray[start.getColumn_0()][start.getRow_0()];
        this.openPriorityQueue.add_1(startNode);
        multipassState.step += (multipassState.step != 2147483647 ? 1 : -4294967295);
    }
    

    function findPathEnd_3(start, target, multipassState) {
        local geographicMapInterface = this.geographicMapInterface;
        local basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0();
        local allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        local targetNode = this.costArray[target.getColumn_0()][target.getRow_0()];
        local current = null;
        local total = 0;
        do {
            current = this.openPriorityQueue.poll_0();
            this.closedSet.add_1(current);
            if (::jcall(current, "equals_1", targetNode)) {
                return this.extractPath_2(start, current);
            }
            local neighbor = null;
            local neighborInfo = null;
            local calculatedCost = 0;
            for (local column = ::jint(current.geographicMapCellPosition.getColumn_0() - 1); (column < ::jint(current.geographicMapCellPosition.getColumn_0() + 2)); column++) {
                for (local row = ::jint(current.geographicMapCellPosition.getRow_0() - 1); (row < ::jint(current.geographicMapCellPosition.getRow_0() + 2)); row++) {
                    if ((((((column > 0) && (row > 0)) && (column < allBinaryTiledLayer.getColumns_0())) && (row < allBinaryTiledLayer.getRows_0())) && geographicMapInterface.isOnMap_1(basicGeographicMapCellPositionFactory.getAt_2(column, row)))) {
                        neighbor = this.costArray[column][row];
                        if (::jcall(this.closedSet, "contains_1", neighbor)) {
                            continue;
                        }
                        neighborInfo = neighbor.pathFindingNodeCostInfoP;
                        calculatedCost = ((neighborInfo.costToEndP + neighborInfo.costFromStartP) + current.pathFindingNodeCostInfoP.totalCostP);
                        if (((calculatedCost < neighborInfo.totalCostP) || !::jcall(this.openPriorityQueue, "contains_1", neighbor))) {
                            neighborInfo.totalCostP = calculatedCost;
                            neighbor.parent = current;
                            if (!::jcall(this.openPriorityQueue, "contains_1", neighbor)) {
                                if (geographicMapInterface.isOfFourDirections_2(current.geographicMapCellPosition, neighbor.geographicMapCellPosition)) {
                                    this.openPriorityQueue.add_1(neighbor);
                                }
                            }
                        }
                    }
                }
            }
            total += (total != 2147483647 ? 1 : -4294967295);
            if ((total > 10)) {
                return this.basicArrayListUtil.getImmutableInstance_0();
            }
        } while (!::jcall(this.openPriorityQueue, "isEmpty_0"));
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function extractPath_2(start, current) {
        local path = ::BasicArrayListD().jinit_BasicArrayListD_0();
        while ((current.parent != ::NullUtil.getInstance_0().NULL_OBJECT)) {
            path.add_1(current.geographicMapCellPosition);
            current = current.parent;
        }
        path.add_1(start);
        this.basicArrayListUtil.reverse_1(path);
        return path;
    }
}



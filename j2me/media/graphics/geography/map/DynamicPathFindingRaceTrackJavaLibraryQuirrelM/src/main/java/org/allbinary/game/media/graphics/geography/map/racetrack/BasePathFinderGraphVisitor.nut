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

::BasePathFinderGraphVisitor <- class(::PathFinderGraphVisitorBase) {
    static jclassname = "BasePathFinderGraphVisitor";
    static jpackage = "org.allbinary.game.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    geographicMapInterface = null;
    edgeMinimum = 0;
    minPathWeight = 0;
    maxPathWeight = 0;

    function initFields_BasePathFinderGraphVisitor() {
        ;
        ;
        ;
        ;
    }
    

    function jinit_BasePathFinderGraphVisitor_4(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight) {
        ::PathFinderGraphVisitorBase.jinit_PathFinderGraphVisitorBase_0.call(this);
        this.initFields_BasePathFinderGraphVisitor();
        this.geographicMapInterface = geographicMapInterface;
        this.edgeMinimum = edgeMinimum;
        this.minPathWeight = minPathWeight;
        this.maxPathWeight = maxPathWeight;
        return this;
    }
    

    function visit_3(graph, startPathFindingNodeList, endPathFindingNodeList) {
    }
    

    function fixPath_3(startPathFindingNodeList, endPathFindingNodeList, pathList) {
        for (local index = ::jint(startPathFindingNodeList.size_0() - 1); (index >= 0); index--) {
            local startPathFindingNode = startPathFindingNodeList.get_1(index);
            pathList.remove_1(startPathFindingNode.geographicMapCellPosition);
            pathList.addAt_2(0, startPathFindingNode.geographicMapCellPosition);
        }
    }
    

    function isValid_1(graphPath) {
        if ((((graphPath.getEdgeList_0().size_0() > this.edgeMinimum) && (graphPath.getWeight_0() < this.maxPathWeight)) && (graphPath.getWeight_0() > this.minPathWeight))) {
            return true;
        } else {
            return false;
        }
    }
    

    function getInvalidReason_1(graphPath) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        if ((graphPath.getEdgeList_0().size_0() < this.edgeMinimum)) {
            stringBuffer.append_1(("Ignoring Small: " + ::jstr(graphPath.getEdgeList_0().size_0())));
        }
        if ((graphPath.getWeight_0() <= this.minPathWeight)) {
            stringBuffer.append_1((" Low Weighted Path: " + ::jstr(graphPath.getWeight_0())));
        }
        if ((graphPath.getWeight_0() >= this.maxPathWeight)) {
            stringBuffer.append_1((" To High Weighted Path: " + ::jstr(graphPath.getWeight_0())));
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}



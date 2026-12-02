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

//1.4.2
::PathFinderGraphHackVisitor <- class(::BasePathFinderGraphVisitor) {
    static jclassname = "PathFinderGraphHackVisitor";
    static jpackage = "org.allbinary.game.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";

    function initFields_PathFinderGraphHackVisitor() {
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
    }
    

    function fixEnd_2(graph, endPathFindingNodeList) {
    }
    

    function fixOverPassEdges_1(graph) {
    }
    

    function fixPath_3(startPathFindingNodeList, endPathFindingNodeList, pathList) {
    }
    

    function removeOverPassEdges_1(pathList) {
    }
    

    function isValid_1(graphPath) {
        return false;
    }
}



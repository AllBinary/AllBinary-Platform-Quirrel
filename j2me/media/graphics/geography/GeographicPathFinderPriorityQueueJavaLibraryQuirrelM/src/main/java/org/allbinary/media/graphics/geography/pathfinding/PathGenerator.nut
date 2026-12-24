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

::PathGenerator <- class(::JObject) {
    static jclassname = "PathGenerator";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " PathGeneratorInterface ";
    static jclinitstate = [0, "PathGenerator"];

    function initFields_PathGenerator() {
    }
    function staticGet_SINGLETON() {
        if (::PathGenerator.jclinitstate[0] != 3) {
            ::jclinit(::PathGenerator);
            if (!("PathGenerator.SINGLETON" in ::jstatic)) {
                ::jstatic["PathGenerator.SINGLETON"] <- null;
                ::jstatic["PathGenerator.SINGLETON"] <- ::PathGenerator().jinit_PathGenerator_0();
            }
        }
        return ::jstatic["PathGenerator.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::PathGenerator.jclinitstate[0] != 3) ::jclinit(::PathGenerator);
        ::jstatic["PathGenerator.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PathGenerator, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::PathGenerator.staticGet_SINGLETON();
    }
    

    function jinit_PathGenerator_0() {
        if (::PathGenerator.jclinitstate[0] != 3) ::jclinit(::PathGenerator);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PathGenerator();
        return this;
    }
    

    function init_2(geographicMapInterface, totalPaths) {
    }
    

    function getInstanceNoCache_3(geographicMapInterface, pathFindingInfo, totalPaths) {
        local geographicMapCellPositionBasicArrayList = this.create_3(geographicMapInterface, pathFindingInfo, totalPaths);
        return geographicMapCellPositionBasicArrayList;
    }
    

    function createList_4(geographicMapInterface, geographicMapCellHistory, pathFindingInfo, totalPaths) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function create_3(geographicMapInterface, pathFindingInfo, totalPaths) {
        local startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList_0();
        local endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList_0();
        local geographicPathFinderInterface = pathFindingInfo.getPathFinder_0();
        local geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPath_3(startPathFindingNodeList, endPathFindingNodeList, totalPaths);
        return geographicMapCellPositionBasicArrayList;
    }
    

    function createN_4(geographicMapInterface, pathFindingInfo, totalPaths, multipassState) {
        local startPathFindingNodeList = pathFindingInfo.getStartPathFindingNodeList_0();
        local endPathFindingNodeList = pathFindingInfo.getEndPathFindingNodeList_0();
        local geographicPathFinderInterface = pathFindingInfo.getPathFinder_0();
        local geographicMapCellPositionBasicArrayList = geographicPathFinderInterface.searchTotalPathN_4(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState);
        return geographicMapCellPositionBasicArrayList;
    }
    

    function isValid_2(pathList, geographicMapCellHistory) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



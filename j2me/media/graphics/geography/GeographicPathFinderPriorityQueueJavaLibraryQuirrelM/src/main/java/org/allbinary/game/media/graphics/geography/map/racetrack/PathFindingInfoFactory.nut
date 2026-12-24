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
::PathFindingInfoFactory <- class(::BasePathFindingInfoFactory) {
    static jclassname = "PathFindingInfoFactory";
    static jpackage = "org.allbinary.game.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    static jclinitstate = [0, "PathFindingInfoFactory"];
    pathFindingInfo = null;
    pathFinder = null;

    function initFields_PathFindingInfoFactory() {
        ;
        ;
    }
    function staticGet_instance() {
        if (::PathFindingInfoFactory.jclinitstate[0] != 3) {
            ::jclinit(::PathFindingInfoFactory);
            if (!("PathFindingInfoFactory.instance" in ::jstatic)) {
                ::jstatic["PathFindingInfoFactory.instance"] <- null;
                ::jstatic["PathFindingInfoFactory.instance"] <- ::PathFindingInfoFactory().jinit_PathFindingInfoFactory_0();
            }
        }
        return ::jstatic["PathFindingInfoFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PathFindingInfoFactory.jclinitstate[0] != 3) ::jclinit(::PathFindingInfoFactory);
        ::jstatic["PathFindingInfoFactory.instance"] <- value;
        return value;
    };
    function staticGet_MAX() {
        if (::PathFindingInfoFactory.jclinitstate[0] != 3) {
            ::jclinit(::PathFindingInfoFactory);
            if (!("PathFindingInfoFactory.MAX" in ::jstatic)) {
                ::jstatic["PathFindingInfoFactory.MAX"] <- 0;
                ::jstatic["PathFindingInfoFactory.MAX"] <- 32768;
            }
        }
        return ::jstatic["PathFindingInfoFactory.MAX"];
    }
    function staticSet_MAX(value) {
        if (::PathFindingInfoFactory.jclinitstate[0] != 3) ::jclinit(::PathFindingInfoFactory);
        ::jstatic["PathFindingInfoFactory.MAX"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PathFindingInfoFactory, ["instance", "MAX"]);
    }
    

    function getInstance_0() {
        return ::PathFindingInfoFactory.staticGet_instance();
    }
    

    function initMax_1(max) {
        if (::PathFindingInfoFactory.jclinitstate[0] != 3) ::jclinit(::PathFindingInfoFactory);
        ::PathFindingInfoFactory.staticSet_MAX(max);
    }
    

    function jinit_PathFindingInfoFactory_0() {
        if (::PathFindingInfoFactory.jclinitstate[0] != 3) ::jclinit(::PathFindingInfoFactory);
        ::BasePathFindingInfoFactory.jinit_BasePathFindingInfoFactory_0.call(this);
        this.initFields_PathFindingInfoFactory();
        this.pathFindingInfo = ::PathFindingInfo().jinit_PathFindingInfo_3(::PathFindingNodeCostInfoFactory().jinit_PathFindingNodeCostInfoFactory_1(::PathFindingInfoFactory.staticGet_MAX()), ::BasicArrayListS().jinit_BasicArrayListS_1(1), ::BasicArrayListS().jinit_BasicArrayListS_1(1));
        this.pathFinder = ::PathFinder().jinit_PathFinder_0();
        return this;
    }
    

    function getInstancePathFindingInfo_2(geographicMapInterface, mapArray) {
        local pathFindingInfo = ::PathFindingInfo().jinit_PathFindingInfo_3(this.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface_0(), ::BasicArrayListS().jinit_BasicArrayListS_1(1), ::BasicArrayListS().jinit_BasicArrayListS_1(1));
        ::RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0().init_0();
        this.init_3(geographicMapInterface, pathFindingInfo, mapArray);
        this.pathFinder.init_1(geographicMapInterface);
        pathFindingInfo.setPathFinder_1(this.pathFinder);
        return pathFindingInfo;
    }
    

    function init_3(geographicMapInterface, pathFindingInfo, mapArray) {
        ::BasePathFindingInfoFactory.init_3.call(this, geographicMapInterface, pathFindingInfo, mapArray);
        this.buildPathFindingNodes_3(geographicMapInterface, pathFindingInfo, mapArray);
    }
    

    function buildPathFindingNodesForCellPosition_4(geographicMapInterface, pathFindingInfo, mapArray, cellPosition) {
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



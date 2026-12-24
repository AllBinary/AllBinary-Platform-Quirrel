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

::PathFindingInfo <- class(::JObject) {
    static jclassname = "PathFindingInfo";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " PathFindingInfoInterface ";
    static jclinitstate = [0, "PathFindingInfo"];
    pathFinder = null;
    startPathFindingNodeList = null;
    endPathFindingNodeList = null;
    pathFindingNodeCostInfoFactoryInterface = null;

    function initFields_PathFindingInfo() {
        this.pathFinder = ::GeographicPathFinderBase.staticGet_NULL_GEOGRAPHIC_PATH_FINDER_BASE();
        ;
        ;
        ;
    }
    function staticGet_NULL_PATH_FINDING_INFO() {
        if (::PathFindingInfo.jclinitstate[0] != 3) {
            ::jclinit(::PathFindingInfo);
            if (!("PathFindingInfo.NULL_PATH_FINDING_INFO" in ::jstatic)) {
                ::jstatic["PathFindingInfo.NULL_PATH_FINDING_INFO"] <- null;
                ::jstatic["PathFindingInfo.NULL_PATH_FINDING_INFO"] <- ::PathFindingInfo().jinit_PathFindingInfo_3(::PathFindingNodeCostInfoFactoryBase.staticGet_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(), ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0(), ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0());
            }
        }
        return ::jstatic["PathFindingInfo.NULL_PATH_FINDING_INFO"];
    }
    function staticSet_NULL_PATH_FINDING_INFO(value) {
        if (::PathFindingInfo.jclinitstate[0] != 3) ::jclinit(::PathFindingInfo);
        ::jstatic["PathFindingInfo.NULL_PATH_FINDING_INFO"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PathFindingInfo, ["NULL_PATH_FINDING_INFO"]);
    }
    

    function jinit_PathFindingInfo_3(pathFindingNodeCostInfoFactoryInterface, startPathFindingNodeList, endPathFindingNodeList) {
        if (::PathFindingInfo.jclinitstate[0] != 3) ::jclinit(::PathFindingInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PathFindingInfo();
        this.pathFindingNodeCostInfoFactoryInterface = pathFindingNodeCostInfoFactoryInterface;
        this.startPathFindingNodeList = startPathFindingNodeList;
        this.endPathFindingNodeList = endPathFindingNodeList;
        return this;
    }
    

    function getStartPathFindingNodeList_0() {
        return this.startPathFindingNodeList;
    }
    

    function getEndPathFindingNodeList_0() {
        return this.endPathFindingNodeList;
    }
    

    function getPathFinder_0() {
        return this.pathFinder;
    }
    

    function addStartPathFindingNode_1(startPathFindingNode) {
        this.startPathFindingNodeList.add_1(startPathFindingNode);
    }
    

    function addEndPathFindingNode_1(endPathFindingNode) {
        this.endPathFindingNodeList.add_1(endPathFindingNode);
    }
    

    function setPathFinder_1(pathFinder) {
        this.pathFinder = pathFinder;
    }
    

    function getPathFindingNodeCostInfoFactoryInterface_0() {
        return this.pathFindingNodeCostInfoFactoryInterface;
    }
}



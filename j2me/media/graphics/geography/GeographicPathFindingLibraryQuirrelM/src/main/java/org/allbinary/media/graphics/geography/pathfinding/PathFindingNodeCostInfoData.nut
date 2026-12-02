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

::PathFindingNodeCostInfoData <- class(::JObject) {
    static jclassname = "PathFindingNodeCostInfoData";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " ";
    MAX_TOTAL_COST = 0;
    MAX_NODE_COST = 0;

    function initFields_PathFindingNodeCostInfoData() {
        this.MAX_TOTAL_COST = ::Integer.staticGet_MAX_VALUE();
        this.MAX_NODE_COST = ::jint(::Integer.staticGet_MAX_VALUE() / 10000);
    }
    function staticGet_instance() {
        if (!("PathFindingNodeCostInfoData.instance" in ::jstatic)) {
            ::jstatic["PathFindingNodeCostInfoData.instance"] <- null;
            ::jstatic["PathFindingNodeCostInfoData.instance"] <- ::PathFindingNodeCostInfoData().jinit_PathFindingNodeCostInfoData_0();
        }
        return ::jstatic["PathFindingNodeCostInfoData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["PathFindingNodeCostInfoData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::PathFindingNodeCostInfoData.staticGet_instance();
    }
    

    function jinit_PathFindingNodeCostInfoData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PathFindingNodeCostInfoData();
        return this;
    }
}



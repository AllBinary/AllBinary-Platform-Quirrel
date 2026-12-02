/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::PathFindingNodeCostInfoFactoryBase <- class(::JObject) {
    static jclassname = "PathFindingNodeCostInfoFactoryBase";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " PathFindingNodeCostInfoFactoryBaseInterface ";

    function initFields_PathFindingNodeCostInfoFactoryBase() {
    }

    function jinit_PathFindingNodeCostInfoFactoryBase_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PathFindingNodeCostInfoFactoryBase();
        return this;
    }
    function staticGet_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE() {
        if (!("PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE" in ::jstatic)) {
            ::jstatic["PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE"] <- null;
            ::jstatic["PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE"] <- ::PathFindingNodeCostInfoFactoryBase().jinit_PathFindingNodeCostInfoFactoryBase_0();
        }
        return ::jstatic["PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE"];
    }
    function staticSet_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(value) {
        ::jstatic["PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE"] <- value;
        return value;
    };
    

    function create_5(geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getTotalCost_3(geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2006 AllBinary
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

::PathFindingNodeCost <- class(::PathFindingNode) {
    static jclassname = "PathFindingNodeCost";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " Comparable ";
    static jclinitstate = [0, "PathFindingNodeCost"];
    commonSeps = null;
    pathFindingNodeCostInfoP = null;

    function initFields_PathFindingNodeCost() {
        this.commonSeps = ::CommonSeps.getInstance_0();
        ;
    }
    function staticGet_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY() {
        if (::PathFindingNodeCost.jclinitstate[0] != 3) {
            ::jclinit(::PathFindingNodeCost);
            if (!("PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY" in ::jstatic)) {
                ::jstatic["PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY"] <- null;
                ::jstatic["PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY"] <- ::jnewarray2(0, 0, null);
            }
        }
        return ::jstatic["PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY"];
    }
    function staticSet_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY(value) {
        if (::PathFindingNodeCost.jclinitstate[0] != 3) ::jclinit(::PathFindingNodeCost);
        ::jstatic["PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PathFindingNodeCost, ["NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY"]);
    }
    

    function jinit_PathFindingNodeCost_3(parent, geographicMapCellPosition, pathFindingNodeCostInfo) {
        if (::PathFindingNodeCost.jclinitstate[0] != 3) ::jclinit(::PathFindingNodeCost);
        ::PathFindingNode.jinit_PathFindingNode_2.call(this, parent, geographicMapCellPosition);
        this.initFields_PathFindingNodeCost();
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo;
        if ((this.geographicMapCellPosition == null)) {
            throw ::Exception().jinit_Exception_1("No GeographicMapCellPosition");
        }
        if ((this.getPathFindingNodeCostInfo_0() == null)) {
            throw ::Exception().jinit_Exception_1("No PathFindingNodeCostInfo");
        }
        return this;
    }
    

    function getPathFindingNodeCostInfo_0() {
        return this.pathFindingNodeCostInfoP;
    }
    

    function setPathFindingNodeCostInfo_1(pathFindingNodeCostInfo) {
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo;
    }
    

    function compareTo_1(pathFindingNodeCost) {
        return ::jcall(this.pathFindingNodeCostInfoP, "compareTo_1", pathFindingNodeCost.pathFindingNodeCostInfoP);
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(::jgetclass(this), "getName_0"));
        stringBuffer.append_1(::CommonLabels.getInstance_0().COLON_SEP);
        stringBuffer.append_1(::jcall(this.getPathFindingNodeCostInfo_0(), "toString_0"));
        stringBuffer.append_1(" Path: ");
        stringBuffer.append_1(::jcall(this.geographicMapCellPosition, "toString_0"));
        local pathFindingNode = this.parent;
        while ((pathFindingNode != null)) {
            stringBuffer.append_1(::jcall(pathFindingNode.geographicMapCellPosition, "toString_0"));
            stringBuffer.append_1(this.commonSeps.SPACE);
            pathFindingNode = pathFindingNode.parent;
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}



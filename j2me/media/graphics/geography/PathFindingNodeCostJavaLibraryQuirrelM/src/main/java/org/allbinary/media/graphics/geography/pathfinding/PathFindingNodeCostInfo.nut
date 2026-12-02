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

::PathFindingNodeCostInfo <- class(::JObject) {
    static jclassname = "PathFindingNodeCostInfo";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " Comparable ";
    pathFindingNodeCostInfoData = null;
    costFromStartP = 0;
    costToEndP = 0;
    totalCostP = 0;

    function initFields_PathFindingNodeCostInfo() {
        this.pathFindingNodeCostInfoData = ::PathFindingNodeCostInfoData.getInstance_0();
        ;
        ;
        this.totalCostP = 0;
    }
    

    function jinit_PathFindingNodeCostInfo_2(costFromStart, costToGoal) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PathFindingNodeCostInfo();
        this.costFromStartP = costFromStart;
        this.costToEndP = costToGoal;
        this.setCalculatedTotalCost_0();
        return this;
    }
    

    function setCostToEnd_1(costToEnd) {
        this.costToEndP = costToEnd;
    }
    

    function setTotalCost_1(totalCost) {
        this.totalCostP = totalCost;
    }
    

    function setCalculatedTotalCost_0() {
        this.totalCostP = (this.costFromStartP + this.costToEndP);
        if ((this.totalCostP > this.pathFindingNodeCostInfoData.MAX_NODE_COST)) {
            throw ::Exception().jinit_Exception_1("Max Cost Exceeded");
        }
    }
    

    function setCostFromStart_1(cost) {
        this.costFromStartP = cost;
    }
    

    function addCostFromStart_1(cost) {
        this.costFromStartP = (this.costFromStartP + cost);
    }
    

    function compareTo_1(pathFindingNodeCostInfo) {
        if ((this.totalCostP < pathFindingNodeCostInfo.totalCostP)) {
            return ::jint(-1);
        } else if ((this.totalCostP > pathFindingNodeCostInfo.totalCostP)) {
            return 1;
        }
        return 0;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(::jgetclass(this), "getName_0"));
        stringBuffer.append_1(::CommonLabels.getInstance_0().COLON_SEP);
        stringBuffer.append_1("CostFromStart: ");
        stringBuffer.appendlong_1(this.costFromStartP);
        stringBuffer.append_1(" CostToEnd: ");
        stringBuffer.appendlong_1(this.costToEndP);
        stringBuffer.append_1(" TotalCost: ");
        stringBuffer.appendlong_1(this.totalCostP);
        return ::jcall(stringBuffer, "toString_0");
    }
}



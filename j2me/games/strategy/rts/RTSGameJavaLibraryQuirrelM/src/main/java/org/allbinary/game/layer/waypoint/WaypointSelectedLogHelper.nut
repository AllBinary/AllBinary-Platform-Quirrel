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
// package org.allbinary.game.layer.waypoint

::WaypointSelectedLogHelper <- class(::WaypointLogHelper) {
    static jclassname = "WaypointSelectedLogHelper";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    static jclinitstate = [0, "WaypointSelectedLogHelper"];
    logUtil = null;
    commonSeps = null;
    stringUtil = null;

    function initFields_WaypointSelectedLogHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
    }

    function jinit_WaypointSelectedLogHelper_0() {
        if (::WaypointSelectedLogHelper.jclinitstate[0] != 3) ::jclinit(::WaypointSelectedLogHelper);
        ::WaypointLogHelper.jinit_WaypointLogHelper_0.call(this);
        this.initFields_WaypointSelectedLogHelper();
        return this;
    }
    function staticGet_instanceC() {
        if (::WaypointSelectedLogHelper.jclinitstate[0] != 3) {
            ::jclinit(::WaypointSelectedLogHelper);
            if (!("WaypointSelectedLogHelper.instanceC" in ::jstatic)) {
                ::jstatic["WaypointSelectedLogHelper.instanceC"] <- null;
                ::jstatic["WaypointSelectedLogHelper.instanceC"] <- ::WaypointSelectedLogHelper().jinit_WaypointSelectedLogHelper_0();
            }
        }
        return ::jstatic["WaypointSelectedLogHelper.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::WaypointSelectedLogHelper.jclinitstate[0] != 3) ::jclinit(::WaypointSelectedLogHelper);
        ::jstatic["WaypointSelectedLogHelper.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WaypointSelectedLogHelper, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::WaypointSelectedLogHelper.staticGet_instanceC();
    }
    

    function onWaypointEvent_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(" onWaypointEvent: ");
        stringBuffer.append_1(::jcall(advancedRTSGameLayer, "getName_0"));
        if ((advancedRTSGameLayer.getParentLayer_0() != null)) {
            stringBuffer.append_1(" With Parent: ");
            stringBuffer.append_1(::jcall(advancedRTSGameLayer.getParentLayer_0(), "getName_0"));
        }
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "onWaypointEvent");
    }
    

    function addWaypointFromBuilding_2(associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(" Adding Waypoint: ");
        stringBuffer.append_1(::jcall(advancedRTSGameLayer, "getName_0"));
        if ((advancedRTSGameLayer.getParentLayer_0() != null)) {
            stringBuffer.append_1(" With Parent: ");
            stringBuffer.append_1(::jcall(advancedRTSGameLayer.getParentLayer_0(), "getName_0"));
        }
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: onWaypointEvent");
    }
    

    function addWaypointFromBuildingList_3(associatedAdvancedRTSGameLayer, advancedRTSGameLayer, list) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(" Waypoints: ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", list));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: onWaypointEvent");
    }
    

    function insertWaypoint_4(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(waypointName);
        stringBuffer.append_1(" Insert: ");
        stringBuffer.append_1(::jcall(rtsLayer, "getName_0"));
        stringBuffer.append_1(" for Waypoint: ");
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: insertWaypoint");
    }
    

    function insertWaypointList_5(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName, list) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(waypointName);
        stringBuffer.append_1(" Insert: ");
        stringBuffer.append_1(::jcall(rtsLayer, "getName_0"));
        stringBuffer.append_1(" Waypoints: ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", list));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: insertWaypoint");
    }
    

    function setRandomGeographicMapCellHistoryList_2(associatedAdvancedRTSGameLayer, pathsList) {
        local size = pathsList.size_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(::CommonLabels.getInstance_0().START);
        stringBuffer.appendint_1(size);
        stringBuffer.append_1(" -> ");
        stringBuffer.append_1(::jcall(this.stringUtil, "toString_1", pathsList));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: setRandomGeographicMapCellHistory");
    }
    

    function moveAwayFromBuilding_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" Trying to move away from building"), "toString_0"), this, "selected: moveAwayFromBuilding");
    }
    

    function needToMove_2(associatedAdvancedRTSGameLayer, unitWaypointBehavior) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(unitWaypointBehavior.getMovementLogicAsString_0()), "toString_0"), this, "needToMove");
    }
    

    function setRandomGeographicMapCellHistory_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" pathsList is null"), "toString_0"), this, "setRandomGeographicMapCellHistory");
    }
    

    function setCurrentPathGeographicMapCellPosition_3(associatedAdvancedRTSGameLayer, existingCurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition) {
        if ((existingCurrentPathGeographicMapCellPosition == null)) {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" currentPathGeographicMapCellPosition: ").append_1(::jcall(this.stringUtil, "toString_1", currentPathGeographicMapCellPosition)), "toString_0"), this, "setCurrentPathGeographicMapCellPosition");
        }
    }
    

    function setNextUnvisitedPathGeographicMapCellPosition_3(associatedAdvancedRTSGameLayer, existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition) {
        if ((existingNextUnvisitedPathGeographicMapCellPosition != nextUnvisitedPathGeographicMapCellPosition)) {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" nextUnvisitedPathGeographicMapCellPosition: ").append_1(::jcall(this.stringUtil, "toString_1", nextUnvisitedPathGeographicMapCellPosition)), "toString_0"), this, "setNextUnvisitedPathGeographicMapCellPosition");
        }
    }
}



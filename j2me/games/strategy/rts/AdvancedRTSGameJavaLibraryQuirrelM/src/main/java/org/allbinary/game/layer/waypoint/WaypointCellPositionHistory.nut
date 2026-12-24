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
// package org.allbinary.game.layer.waypoint

::WaypointCellPositionHistory <- class(::JObject) {
    static jclassname = "WaypointCellPositionHistory";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    static jclinitstate = [0, "WaypointCellPositionHistory"];
    positionList = null;
    layerList = null;

    function initFields_WaypointCellPositionHistory() {
        this.positionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.layerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_WaypointCellPositionHistory_0() {
        if (::WaypointCellPositionHistory.jclinitstate[0] != 3) ::jclinit(::WaypointCellPositionHistory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WaypointCellPositionHistory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::WaypointCellPositionHistory.jclinitstate[0] != 3) {
            ::jclinit(::WaypointCellPositionHistory);
            if (!("WaypointCellPositionHistory.SINGLETON" in ::jstatic)) {
                ::jstatic["WaypointCellPositionHistory.SINGLETON"] <- null;
                ::jstatic["WaypointCellPositionHistory.SINGLETON"] <- ::WaypointCellPositionHistory().jinit_WaypointCellPositionHistory_0();
            }
        }
        return ::jstatic["WaypointCellPositionHistory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::WaypointCellPositionHistory.jclinitstate[0] != 3) ::jclinit(::WaypointCellPositionHistory);
        ::jstatic["WaypointCellPositionHistory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WaypointCellPositionHistory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::WaypointCellPositionHistory.staticGet_SINGLETON();
    }
    

    function add_2(cellPosition, layerInterface) {
        this.positionList.add_1(cellPosition);
        this.layerList.add_1(layerInterface);
    }
    

    function addList_2(list, layerInterface) {
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            this.add_2(list.get_1(index), layerInterface);
        }
    }
    

    function remove_1(cellPosition) {
        local index = ::jcall(this.positionList, "indexOf_1", cellPosition);
        if ((index >= 0)) {
            this.positionList.removeAt_1(index);
            this.layerList.removeAt_1(index);
        }
    }
    

    function removeLayer_1(layerInterface) {
        local index = 0;
        while ((index != ::jint(-1))) {
            index = ::jcall(this.layerList, "indexOf_1", layerInterface);
            if ((index >= 0)) {
                this.positionList.removeAt_1(index);
                this.layerList.removeAt_1(index);
            }
        }
    }
    

    function clear_0() {
        this.positionList.clear_0();
        this.layerList.clear_0();
    }
    

    function isCellPositionWithDrop_1(cellPosition) {
        return ::jcall(this.positionList, "contains_1", cellPosition);
    }
    

    function anyCellPositionWithDrop_1(list) {
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            if (this.isCellPositionWithDrop_1(list.get_1(index))) {
                return true;
            }
        }
        return false;
    }
    

    function getLayerInterface_1(cellPosition) {
        local index = ::jcall(this.positionList, "indexOf_1", cellPosition);
        if ((index >= 0)) {
            return this.layerList.get_1(index);
        } else {
            return ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER();
        }
    }
}



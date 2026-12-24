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
// package org.allbinary.media.graphics.geography.map.drop

::DropCellPositionHistory <- class(::JObject) {
    static jclassname = "DropCellPositionHistory";
    static jpackage = "org.allbinary.media.graphics.geography.map.drop";
    static jinterfaces = " ";
    static jclinitstate = [0, "DropCellPositionHistory"];
    cellPositionFactory = null;
    positionList = null;
    layerList = null;

    function initFields_DropCellPositionHistory() {
        this.cellPositionFactory = ::CellPositionFactory.getInstance_0();
        this.positionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.layerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_DropCellPositionHistory_0() {
        if (::DropCellPositionHistory.jclinitstate[0] != 3) ::jclinit(::DropCellPositionHistory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DropCellPositionHistory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::DropCellPositionHistory.jclinitstate[0] != 3) {
            ::jclinit(::DropCellPositionHistory);
            if (!("DropCellPositionHistory.SINGLETON" in ::jstatic)) {
                ::jstatic["DropCellPositionHistory.SINGLETON"] <- null;
                ::jstatic["DropCellPositionHistory.SINGLETON"] <- ::DropCellPositionHistory().jinit_DropCellPositionHistory_0();
            }
        }
        return ::jstatic["DropCellPositionHistory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::DropCellPositionHistory.jclinitstate[0] != 3) ::jclinit(::DropCellPositionHistory);
        ::jstatic["DropCellPositionHistory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DropCellPositionHistory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::DropCellPositionHistory.staticGet_SINGLETON();
    }
    

    function add_2(cellPosition, layerInterface) {
        this.positionList.add_1(cellPosition);
        this.layerList.add_1(layerInterface);
    }
    

    function addAll_2(list, layerInterface) {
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
    

    function removeAll_1(layerInterface) {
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
    

    function getCellPositionWithDrop_1(list) {
        local cellPosition = null;
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            cellPosition = list.get_1(index);
            if (this.isCellPositionWithDrop_1(cellPosition)) {
                return cellPosition;
            }
        }
        return this.cellPositionFactory.NONE;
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



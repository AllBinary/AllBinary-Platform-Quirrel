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
// package org.allbinary.media.graphics.geography.map

::CellPositionsUtil <- class(::JObject) {
    static jclassname = "CellPositionsUtil";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    static jclinitstate = [0, "CellPositionsUtil"];
    reusableSingleThreadedSurroundingList = null;
    surroundArray = null;

    function initFields_CellPositionsUtil() {
        this.reusableSingleThreadedSurroundingList = ::BasicArrayListS().jinit_BasicArrayListS_1(8);
        this.surroundArray = [[::jint(-1), ::jint(-1)], [0, ::jint(-1)], [1, ::jint(-1)], [::jint(-1), 1], [0, 1], [1, 1], [1, 0], [::jint(-1), 0]];
    }

    function jinit_CellPositionsUtil_0() {
        if (::CellPositionsUtil.jclinitstate[0] != 3) ::jclinit(::CellPositionsUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CellPositionsUtil();
        return this;
    }
    function staticGet_instance() {
        if (::CellPositionsUtil.jclinitstate[0] != 3) {
            ::jclinit(::CellPositionsUtil);
            if (!("CellPositionsUtil.instance" in ::jstatic)) {
                ::jstatic["CellPositionsUtil.instance"] <- null;
                ::jstatic["CellPositionsUtil.instance"] <- ::CellPositionsUtil().jinit_CellPositionsUtil_0();
            }
        }
        return ::jstatic["CellPositionsUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::CellPositionsUtil.jclinitstate[0] != 3) ::jclinit(::CellPositionsUtil);
        ::jstatic["CellPositionsUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CellPositionsUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CellPositionsUtil.staticGet_instance();
    }
    

    function getAll_5(geographicMapInterface, topRightGeographicMapCellPosition, columns, rows, reusableList) {
        reusableList.clear_0();
        local geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0();
        local lastColumn = ::jint(topRightGeographicMapCellPosition.getColumn_0() + columns);
        local lastRow = ::jint(topRightGeographicMapCellPosition.getRow_0() + rows);
        if (((((columns > 1) && (lastColumn > geographicMapInterface.getAllBinaryTiledLayer_0().getColumns_0()))) || (((rows > 1) && (lastRow > geographicMapInterface.getAllBinaryTiledLayer_0().getRows_0()))))) {
            return reusableList;
        }
        for (local rowIndex = 0; (rowIndex < rows); rowIndex++) {
            for (local columnIndex = 0; (columnIndex < columns); columnIndex++) {
                local geographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(::jint(topRightGeographicMapCellPosition.getColumn_0() + columnIndex), ::jint(topRightGeographicMapCellPosition.getRow_0() + rowIndex));
                reusableList.add_1(geographicMapCellPosition);
            }
        }
        return reusableList;
    }
    

    function getAllSurrounding_3(geographicMapInterface, occupyList, reusableList) {
        reusableList.clear_0();
        for (local index = ::jint(occupyList.size_0() - 1); (index >= 0); index--) {
            local layerGeographicMapCellPosition = occupyList.get_1(index);
            local surroundingGeographicMapCellPositionList = this.getAllSurroundingAt_3(geographicMapInterface, layerGeographicMapCellPosition, this.reusableSingleThreadedSurroundingList);
            for (local index2 = ::jint(surroundingGeographicMapCellPositionList.size_0() - 1); (index2 >= 0); index2--) {
                local geographicMapCellPosition = surroundingGeographicMapCellPositionList.get_1(index2);
                if ((!::jcall(reusableList, "contains_1", geographicMapCellPosition) && !::jcall(occupyList, "contains_1", geographicMapCellPosition))) {
                    reusableList.add_1(geographicMapCellPosition);
                }
            }
        }
        return reusableList;
    }
    

    function getAllSurroundingAt_3(geographicMapInterface, layerGeographicMapCellPosition, reusableSurroundingList) {
        reusableSurroundingList.clear_0();
        local geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0();
        local tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        local row = 0;
        local column = 0;
        for (local index = 0; (index < 8); index++) {
            column = ::jint(layerGeographicMapCellPosition.getColumn_0() + this.surroundArray[index][0]);
            row = ::jint(layerGeographicMapCellPosition.getRow_0() + this.surroundArray[index][1]);
            if (tiledLayer.isOnTileLayer_2(column, row)) {
                local geographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(column, row);
                reusableSurroundingList.add_1(geographicMapCellPosition);
            }
        }
        return reusableSurroundingList;
    }
}



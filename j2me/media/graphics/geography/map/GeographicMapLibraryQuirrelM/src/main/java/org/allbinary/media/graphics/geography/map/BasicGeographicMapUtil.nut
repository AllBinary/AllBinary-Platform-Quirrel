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
#allow-switch-statement

::BasicGeographicMapUtil <- class(::JObject) {
    static jclassname = "BasicGeographicMapUtil";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicGeographicMapUtil"];
    logUtil = null;

    function initFields_BasicGeographicMapUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_BasicGeographicMapUtil_0() {
        if (::BasicGeographicMapUtil.jclinitstate[0] != 3) ::jclinit(::BasicGeographicMapUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicGeographicMapUtil();
        return this;
    }
    function staticGet_instance() {
        if (::BasicGeographicMapUtil.jclinitstate[0] != 3) {
            ::jclinit(::BasicGeographicMapUtil);
            if (!("BasicGeographicMapUtil.instance" in ::jstatic)) {
                ::jstatic["BasicGeographicMapUtil.instance"] <- null;
                ::jstatic["BasicGeographicMapUtil.instance"] <- ::BasicGeographicMapUtil().jinit_BasicGeographicMapUtil_0();
            }
        }
        return ::jstatic["BasicGeographicMapUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicGeographicMapUtil.jclinitstate[0] != 3) ::jclinit(::BasicGeographicMapUtil);
        ::jstatic["BasicGeographicMapUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicGeographicMapUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicGeographicMapUtil.staticGet_instance();
    }
    

    function getBorderingRow_2(direction, oldGeographicMapCellPosition) {
        local LOCATION_CHANGE = 1;
        switch (direction) {
        case 0:
                return oldGeographicMapCellPosition.getRow_0();
        case 1:
                return oldGeographicMapCellPosition.getRow_0();
        case 2:
                return ::jint(oldGeographicMapCellPosition.getRow_0() + LOCATION_CHANGE);
        case 3:
                return ::jint(oldGeographicMapCellPosition.getRow_0() - LOCATION_CHANGE);
        default:
                throw ::Exception().jinit_Exception_1("Only Four Directions");
        }
    }
    

    function getBorderingColumn_2(direction, oldGeographicMapCellPosition) {
        local LOCATION_CHANGE = 1;
        switch (direction) {
        case 0:
                return ::jint(oldGeographicMapCellPosition.getColumn_0() - LOCATION_CHANGE);
        case 1:
                return ::jint(oldGeographicMapCellPosition.getColumn_0() + LOCATION_CHANGE);
        case 2:
                return oldGeographicMapCellPosition.getColumn_0();
        case 3:
                return oldGeographicMapCellPosition.getColumn_0();
        default:
                throw ::Exception().jinit_Exception_1("Only Four Directions");
        }
    }
    

    function isSameCellPosition_2(fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        local fromColumn = fromGeographicMapCellPosition.getColumn_0();
        local fromRow = fromGeographicMapCellPosition.getRow_0();
        local goColumn = toGeographicMapCellPosition.getColumn_0();
        local goRow = toGeographicMapCellPosition.getRow_0();
        if (((fromColumn == goColumn) && (fromRow == goRow))) {
            return true;
        } else {
            return false;
        }
    }
    

    function createAllBinaryTiledLayerArray_1(geographicMapInterfaceArray) {
        local tiledLayerArray = ::jnewarray(geographicMapInterfaceArray.len(), null);
        return this.getAllBinaryTiledLayerArray_3(geographicMapInterfaceArray, tiledLayerArray, 0);
    }
    

    function getAllBinaryTiledLayerArray_3(geographicMapInterfaceArray, tiledLayerArray, startIndex) {
        local geographicMapInterface = null;
        local size = geographicMapInterfaceArray.len();
        local count = 0;
        for (local index = ::jint(size + startIndex); ((--index == -2147483649 ? (index += 4294967296) : index) >= startIndex); ) {
            geographicMapInterface = geographicMapInterfaceArray[index];
            { let jix1 = count++; tiledLayerArray[jix1] = geographicMapInterface.getAllBinaryTiledLayer_0() };
        }
        return tiledLayerArray;
    }
    

    function move_3(geographicMapInterfaceArray, dx, dy) {
        local geographicMapInterface = null;
        local size = geographicMapInterfaceArray.len();
        for (local index = size; ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            geographicMapInterface = geographicMapInterfaceArray[index];
            geographicMapInterface.getAllBinaryTiledLayer_0().moveDXY_2(dx, dy);
        }
    }
    

    function setPosition_3(geographicMapInterfaceArray, x, y) {
        local geographicMapInterface = null;
        local size = geographicMapInterfaceArray.len();
        for (local index = size; ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            geographicMapInterface = geographicMapInterfaceArray[index];
            geographicMapInterface.getAllBinaryTiledLayer_0().setPosition_3(x, y, geographicMapInterface.getAllBinaryTiledLayer_0().getZP_0());
        }
    }
}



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
// package org.allbinary.game.layer.geographic.map

::LayerPartialCellPositionsUtil <- class(::JObject) {
    static jclassname = "LayerPartialCellPositionsUtil";
    static jpackage = "org.allbinary.game.layer.geographic.map";
    static jinterfaces = " ";
    static jclinitstate = [0, "LayerPartialCellPositionsUtil"];

    function initFields_LayerPartialCellPositionsUtil() {
    }

    function jinit_LayerPartialCellPositionsUtil_0() {
        if (::LayerPartialCellPositionsUtil.jclinitstate[0] != 3) ::jclinit(::LayerPartialCellPositionsUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerPartialCellPositionsUtil();
        return this;
    }
    function staticGet_instance() {
        if (::LayerPartialCellPositionsUtil.jclinitstate[0] != 3) {
            ::jclinit(::LayerPartialCellPositionsUtil);
            if (!("LayerPartialCellPositionsUtil.instance" in ::jstatic)) {
                ::jstatic["LayerPartialCellPositionsUtil.instance"] <- null;
                ::jstatic["LayerPartialCellPositionsUtil.instance"] <- ::LayerPartialCellPositionsUtil().jinit_LayerPartialCellPositionsUtil_0();
            }
        }
        return ::jstatic["LayerPartialCellPositionsUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::LayerPartialCellPositionsUtil.jclinitstate[0] != 3) ::jclinit(::LayerPartialCellPositionsUtil);
        ::jstatic["LayerPartialCellPositionsUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LayerPartialCellPositionsUtil, ["instance"]);
    }
    

    function getAll_3(geographicMapInterface, layerInterface, reusableList) {
        reusableList.clear_0();
        local topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(layerInterface.getXP_0(), layerInterface.getYP_0());
        local topRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(::jint(layerInterface.getXP_0() + layerInterface.getWidth_0()), layerInterface.getYP_0());
        local bottomLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(layerInterface.getXP_0(), ::jint(layerInterface.getYP_0() + layerInterface.getHeight_0()));
        local bottomRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(::jint(layerInterface.getXP_0() + layerInterface.getWidth_0()), ::jint(layerInterface.getYP_0() + layerInterface.getHeight_0()));
        if ((topLeftGeographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            reusableList.add_1(topLeftGeographicMapCellPosition);
        }
        if (((topRightGeographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && (topLeftGeographicMapCellPosition != topRightGeographicMapCellPosition))) {
            reusableList.add_1(topRightGeographicMapCellPosition);
        }
        if (((bottomLeftGeographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !::jcall(reusableList, "contains_1", bottomLeftGeographicMapCellPosition))) {
            reusableList.add_1(bottomLeftGeographicMapCellPosition);
        }
        if (((bottomRightGeographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !::jcall(reusableList, "contains_1", bottomRightGeographicMapCellPosition))) {
            reusableList.add_1(bottomRightGeographicMapCellPosition);
        }
        return reusableList;
    }
    

    function getAllDXY_5(geographicMapInterface, layerInterface, dx, dy, reusableList) {
        reusableList.clear_0();
        local topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(::jint(layerInterface.getXP_0() + dx), ::jint(layerInterface.getYP_0() + dy));
        local topRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(::jint(::jint(layerInterface.getXP_0() + layerInterface.getWidth_0()) + dx), ::jint(layerInterface.getYP_0() + dy));
        local bottomLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(::jint(layerInterface.getXP_0() + dx), ::jint(::jint(layerInterface.getYP_0() + layerInterface.getHeight_0()) + dy));
        local bottomRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(::jint(::jint(layerInterface.getXP_0() + layerInterface.getWidth_0()) + dx), ::jint(::jint(layerInterface.getYP_0() + layerInterface.getHeight_0()) + dy));
        if ((topLeftGeographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            reusableList.add_1(topLeftGeographicMapCellPosition);
        }
        if (((topRightGeographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && (topLeftGeographicMapCellPosition != topRightGeographicMapCellPosition))) {
            reusableList.add_1(topRightGeographicMapCellPosition);
        }
        if (((bottomLeftGeographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !::jcall(reusableList, "contains_1", bottomLeftGeographicMapCellPosition))) {
            reusableList.add_1(bottomLeftGeographicMapCellPosition);
        }
        if (((bottomRightGeographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !::jcall(reusableList, "contains_1", bottomRightGeographicMapCellPosition))) {
            reusableList.add_1(bottomRightGeographicMapCellPosition);
        }
        return reusableList;
    }
    

    function getInstance_0() {
        return ::LayerPartialCellPositionsUtil.staticGet_instance();
    }
}



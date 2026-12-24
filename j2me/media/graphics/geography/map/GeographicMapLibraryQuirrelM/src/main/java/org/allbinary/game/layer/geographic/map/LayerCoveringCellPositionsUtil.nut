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

::LayerCoveringCellPositionsUtil <- class(::JObject) {
    static jclassname = "LayerCoveringCellPositionsUtil";
    static jpackage = "org.allbinary.game.layer.geographic.map";
    static jinterfaces = " ";
    static jclinitstate = [0, "LayerCoveringCellPositionsUtil"];
    cellPositionsUtil = null;

    function initFields_LayerCoveringCellPositionsUtil() {
        this.cellPositionsUtil = ::CellPositionsUtil.getInstance_0();
    }

    function jinit_LayerCoveringCellPositionsUtil_0() {
        if (::LayerCoveringCellPositionsUtil.jclinitstate[0] != 3) ::jclinit(::LayerCoveringCellPositionsUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerCoveringCellPositionsUtil();
        return this;
    }
    function staticGet_instance() {
        if (::LayerCoveringCellPositionsUtil.jclinitstate[0] != 3) {
            ::jclinit(::LayerCoveringCellPositionsUtil);
            if (!("LayerCoveringCellPositionsUtil.instance" in ::jstatic)) {
                ::jstatic["LayerCoveringCellPositionsUtil.instance"] <- null;
                ::jstatic["LayerCoveringCellPositionsUtil.instance"] <- ::LayerCoveringCellPositionsUtil().jinit_LayerCoveringCellPositionsUtil_0();
            }
        }
        return ::jstatic["LayerCoveringCellPositionsUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::LayerCoveringCellPositionsUtil.jclinitstate[0] != 3) ::jclinit(::LayerCoveringCellPositionsUtil);
        ::jstatic["LayerCoveringCellPositionsUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LayerCoveringCellPositionsUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LayerCoveringCellPositionsUtil.staticGet_instance();
    }
    

    function getAllXY_5(geographicMapInterface, layerInterface, x, y, reusableList) {
        local topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY_2(x, y);
        return this.getAll_4(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList);
    }
    

    function getAll_4(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList) {
        reusableList.clear_0();
        local columns = ::jint(layerInterface.getWidth_0() / geographicMapInterface.getAllBinaryTiledLayer_0().getCellWidth_0());
        local rows = ::jint(layerInterface.getHeight_0() / geographicMapInterface.getAllBinaryTiledLayer_0().getCellHeight_0());
        if ((columns == 0)) {
            columns = 1;
        }
        if ((rows == 0)) {
            rows = 1;
        }
        return this.cellPositionsUtil.getAll_5(geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList);
    }
}



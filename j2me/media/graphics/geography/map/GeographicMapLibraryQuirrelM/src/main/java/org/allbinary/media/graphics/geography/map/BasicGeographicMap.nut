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

::BasicGeographicMap <- class(::SimpleGeographicMap) {
    static jclassname = "BasicGeographicMap";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " GeographicMapInterface ";
    static jclinitstate = [0, "BasicGeographicMap"];
    mathUtil = null;
    geographicMapCellPositionFactory = null;
    geographicMapCellPositionFactoryInterface = null;
    geographicMapCellTypeFactory = null;

    function initFields_BasicGeographicMap() {
        this.mathUtil = ::MathUtil.getInstance_0();
        ;
        ;
        ;
    }
    function staticGet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY() {
        if (::BasicGeographicMap.jclinitstate[0] != 3) {
            ::jclinit(::BasicGeographicMap);
            if (!("BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY" in ::jstatic)) {
                ::jstatic["BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY"] <- null;
                ::jstatic["BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY"];
    }
    function staticSet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(value) {
        if (::BasicGeographicMap.jclinitstate[0] != 3) ::jclinit(::BasicGeographicMap);
        ::jstatic["BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicGeographicMap, ["NULL_BASIC_GEOGRAPHIC_MAP_ARRAY"]);
    }
    

    function jinit_BasicGeographicMap_9(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory) {
        if (::BasicGeographicMap.jclinitstate[0] != 3) ::jclinit(::BasicGeographicMap);
        ::SimpleGeographicMap.jinit_SimpleGeographicMap_6.call(this, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor);
        this.initFields_BasicGeographicMap();
        this.geographicMapCellPositionFactoryInterface = geographicMapCellPositionFactoryInterface;
        this.geographicMapCellPositionFactory = geographicMapCellPositionBaseFactory.getInstance_1(this);
        this.geographicMapCellTypeFactory = geographicMapCellTypeFactory;
        return this;
    }
    

    function getCellPosition_2(direction, oldGeographicMapCellPosition) {
        switch (direction) {
        case 0:
                return this.geographicMapCellPositionFactory.getAt_2(::jint(oldGeographicMapCellPosition.getColumn_0() - 1), oldGeographicMapCellPosition.getRow_0());
        case 1:
                return this.geographicMapCellPositionFactory.getAt_2(::jint(oldGeographicMapCellPosition.getColumn_0() + 1), oldGeographicMapCellPosition.getRow_0());
        case 2:
                return this.geographicMapCellPositionFactory.getAt_2(oldGeographicMapCellPosition.getColumn_0(), ::jint(oldGeographicMapCellPosition.getRow_0() - 1));
        case 3:
                return this.geographicMapCellPositionFactory.getAt_2(oldGeographicMapCellPosition.getColumn_0(), ::jint(oldGeographicMapCellPosition.getRow_0() + 1));
        default:
                throw ::Exception().jinit_Exception_1("Only Four Directions");
        }
    }
    

    function getCellPositionNoThrow_2(direction, oldGeographicMapCellPosition) {
        switch (direction) {
        case 0:
                if ((::jint(oldGeographicMapCellPosition.getColumn_0() - 1) >= 0)) {
                    return this.geographicMapCellPositionFactory.getAt_2(::jint(oldGeographicMapCellPosition.getColumn_0() - 1), oldGeographicMapCellPosition.getRow_0());
                } else {
                    return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
                }
        case 1:
                if ((::jint(oldGeographicMapCellPosition.getColumn_0() + 1) < this.getAllBinaryTiledLayer_0().getColumns_0())) {
                    return this.geographicMapCellPositionFactory.getAt_2(::jint(oldGeographicMapCellPosition.getColumn_0() + 1), oldGeographicMapCellPosition.getRow_0());
                } else {
                    return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
                }
        case 2:
                if ((::jint(oldGeographicMapCellPosition.getRow_0() - 1) >= 0)) {
                    return this.geographicMapCellPositionFactory.getAt_2(oldGeographicMapCellPosition.getColumn_0(), ::jint(oldGeographicMapCellPosition.getRow_0() - 1));
                } else {
                    return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
                }
        case 3:
                if ((::jint(oldGeographicMapCellPosition.getRow_0() + 1) < this.getAllBinaryTiledLayer_0().getRows_0())) {
                    return this.geographicMapCellPositionFactory.getAt_2(oldGeographicMapCellPosition.getColumn_0(), ::jint(oldGeographicMapCellPosition.getRow_0() + 1));
                } else {
                    return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
                }
        default:
                return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        }
    }
    

    function isOfFourDirections_2(oldGeographicMapCellPosition, newGeographicMapCellPosition) {
        for (local index = 0; (index < 4); index++) {
            if ((newGeographicMapCellPosition == this.getCellPositionNoThrow_2(index, oldGeographicMapCellPosition))) {
                return true;
            }
        }
        return false;
    }
    

    function getCellPositionAtXY_2(x, y) {
        local allBinaryTiledLayer = this.getAllBinaryTiledLayer_0();
        local i_column = this.mathUtil.abs_1(::jint(x / allBinaryTiledLayer.getCellHeight_0()));
        local i_row = this.mathUtil.abs_1(::jint(y / allBinaryTiledLayer.getCellWidth_0()));
        return this.geographicMapCellPositionFactory.getAt_2(i_column, i_row);
    }
    

    function getCellPositionAtXYNoThrow_2(x, y) {
        local allBinaryTiledLayer = this.getAllBinaryTiledLayer_0();
        local i_column = this.mathUtil.abs_1(::jint(x / allBinaryTiledLayer.getCellHeight_0()));
        local i_row = this.mathUtil.abs_1(::jint(y / allBinaryTiledLayer.getCellWidth_0()));
        if (((allBinaryTiledLayer.getColumns_0() > i_column) && (allBinaryTiledLayer.getRows_0() > i_row))) {
            try {
                return this.geographicMapCellPositionFactory.getAt_2(i_column, i_row);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
                } else {
                    throw jcaught0;
                }
            }
        } else {
            return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        }
    }
    

    function isOnMap_1(geographicMapCellPosition) {
        local allBinaryTiledLayer = this.getAllBinaryTiledLayer_0();
        local i_column = geographicMapCellPosition.getColumn_0();
        local i_row = geographicMapCellPosition.getRow_0();
        if (((allBinaryTiledLayer.getColumns_0() > i_column) && (allBinaryTiledLayer.getRows_0() > i_row))) {
            return true;
        } else {
            return false;
        }
    }
    

    function getCellPositionAtNoThrow_5(x, y, x2, y2, geographicMapCellPositionList) {
        geographicMapCellPositionList.clear_0();
        local allBinaryTiledLayer = this.getAllBinaryTiledLayer_0();
        local i_columnMin = this.mathUtil.abs_1(::jint(x / allBinaryTiledLayer.getCellHeight_0()));
        local i_rowMin = this.mathUtil.abs_1(::jint(y / allBinaryTiledLayer.getCellWidth_0()));
        local i_columnMax = ::jint(this.mathUtil.abs_1(::jint(x2 / allBinaryTiledLayer.getCellHeight_0())) + 1);
        local i_rowMax = ::jint(this.mathUtil.abs_1(::jint(y2 / allBinaryTiledLayer.getCellWidth_0())) + 1);
        for (local columnIndex = i_columnMin; (columnIndex < i_columnMax); columnIndex++) {
            for (local rowIndex = i_rowMin; (rowIndex < i_rowMax); rowIndex++) {
                if (((allBinaryTiledLayer.getColumns_0() > columnIndex) && (allBinaryTiledLayer.getRows_0() > rowIndex))) {
                    geographicMapCellPositionList.add_1(this.geographicMapCellPositionFactory.getAt_2(columnIndex, rowIndex));
                }
            }
        }
        return geographicMapCellPositionList;
    }
    

    function getCellPositionsAt_3(layer, currentCellPositionArray, cellPositionArray) {
        local hasChanged = false;
        local size = cellPositionArray.len();
        local size2 = cellPositionArray[0].len();
        local xPortion = ::jint(layer.getXP_0() / (::jint(size - 1)));
        local yPortion = ::jint(layer.getYP_0() / (::jint(size - 1)));
        for (local index = 0; (index < size); index++) {
            for (local index2 = 0; (index2 < size2); index2++) {
                local x = ::jint(xPortion * index);
                local y = ::jint(yPortion * index);
                cellPositionArray[index][index2] = this.getCellPositionAtXY_2(x, y);
                if ((currentCellPositionArray[index][index2] != cellPositionArray[index][index2])) {
                    hasChanged = true;
                }
            }
        }
        return hasChanged;
    }
    

    function getCellTypeAtXY_2(x, y) {
        local cellPosition = this.getCellPositionAtXY_2(x, y);
        return this.getCellTypeAt_1(cellPosition);
    }
    

    function getGeographicMapCellPositionFactory_0() {
        return this.geographicMapCellPositionFactory;
    }
    

    function getGeographicMapCellPositionFactoryInterface_0() {
        return this.geographicMapCellPositionFactoryInterface;
    }
    

    function getGeographicMapCellTypeFactory_0() {
        return this.geographicMapCellTypeFactory;
    }
    

    function getId_0() {
        return ::SimpleGeographicMap.getId_0.call(this);
    }
    

    function getName_0() {
        return ::SimpleGeographicMap.getName_0.call(this);
    }
    

    function reset_0() {
        ::SimpleGeographicMap.reset_0.call(this);
    }
    

    function getAllBinaryTiledLayer_0() {
        return ::SimpleGeographicMap.getAllBinaryTiledLayer_0.call(this);
    }
    

    function getCellTypeFromMapCellTypeInt_1(cellTypeId) {
        return ::SimpleGeographicMap.getCellTypeFromMapCellTypeInt_1.call(this, cellTypeId);
    }
    

    function getCellTypeAt_1(cellPosition) {
        return ::SimpleGeographicMap.getCellTypeAt_1.call(this, cellPosition);
    }
    

    function getForegroundBasicColor_0() {
        return ::SimpleGeographicMap.getForegroundBasicColor_0.call(this);
    }
    

    function getBackgroundBasicColor_0() {
        return ::SimpleGeographicMap.getBackgroundBasicColor_0.call(this);
    }
}



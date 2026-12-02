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

::BasicGeographicMapCellPositionFactory <- class(::JObject) {
    static jclassname = "BasicGeographicMapCellPositionFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    logUtil = null;
    geographicMapCellPositionArray = null;
    geographicMapInterface = null;
    geographicMapCellPositionFactoryInterface = null;
    columns = 0;
    rows = 0;
    tiledLayer = null;

    function initFields_BasicGeographicMapCellPositionFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_BasicGeographicMapCellPositionFactory_1(geographicMapInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicGeographicMapCellPositionFactory();
        this.geographicMapInterface = geographicMapInterface;
        this.geographicMapCellPositionFactoryInterface = this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface_0();
        this.tiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer_0();
        this.columns = this.tiledLayer.getColumns_0();
        this.rows = this.tiledLayer.getRows_0();
        this.geographicMapCellPositionArray = ::jnewarray2(this.rows, this.columns, null);
        this.init_0();
        return this;
    }
    

    function init_0() {
        local tiledLayer = this.tiledLayer;
        local columns = this.getColumns_0();
        local rows = this.getRows_0();
        local width = tiledLayer.getCellWidth_0();
        local height = tiledLayer.getCellHeight_0();
        for (local column = 0; (column < columns); column++) {
            for (local row = 0; (row < rows); row++) {
                this.createInstance_4(column, row, width, height);
            }
        }
    }
    

    function visit_1(geographicMapCelPositionFactoryInitVisitorInterface) {
        local tiledLayer = this.tiledLayer;
        local columns = this.getColumns_0();
        local rows = this.getRows_0();
        try {
            local cellPosition = null;
            for (local column = 0; (column < columns); column++) {
                for (local row = 0; (row < rows); row++) {
                    cellPosition = this.getAt_2(column, row);
                    geographicMapCelPositionFactoryInitVisitorInterface.visit_2(tiledLayer, cellPosition);
                }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonSeps = ::CommonSeps.getInstance_0();
            this.logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1(commonSeps.BRACKET_OPEN).appendint_1(rows).append_1(commonSeps.BRACKET_CLOSE).append_1(commonSeps.BRACKET_OPEN).appendint_1(columns).append_1(commonSeps.BRACKET_CLOSE), "toString_0"), this, "visit", e);
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getAt_2(i_column, i_row) {
        return this.geographicMapCellPositionArray[i_row][i_column];
    }
    

    function getInstance_1(anotherMapGeographicMapCellPosition) {
        return this.getAt_2(anotherMapGeographicMapCellPosition.getColumn_0(), anotherMapGeographicMapCellPosition.getRow_0());
    }
    

    function createInstance_4(i_column, i_row, width, height) {
        local cellPositionCanBeNull = this.geographicMapCellPositionArray[i_row][i_column];
        if ((cellPositionCanBeNull == null)) {
            cellPositionCanBeNull = this.geographicMapCellPositionFactoryInterface.getInstance_7(this.geographicMapInterface, i_column, i_row, this.columns, this.rows, width, height);
            this.geographicMapCellPositionArray[i_row][i_column] = cellPositionCanBeNull;
        }
        return cellPositionCanBeNull;
    }
    

    function getColumns_0() {
        return this.columns;
    }
    

    function getRows_0() {
        return this.rows;
    }
}



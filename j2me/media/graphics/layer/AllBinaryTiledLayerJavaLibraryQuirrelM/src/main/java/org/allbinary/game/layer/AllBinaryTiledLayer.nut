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
// package org.allbinary.game.layer

::AllBinaryTiledLayer <- class(::Layer) {
    static jclassname = "AllBinaryTiledLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " NamedInterface PaintableInterface ";
    cellWidth = 0;
    cellHeight = 0;
    halfWidth = 0;
    halfHeight = 0;
    halfCellWidth = 0;
    halfCellHeight = 0;
    dataId = null;

    function initFields_AllBinaryTiledLayer() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_AllBinaryTiledLayer_5(dataId, width, height, cellWidth, cellHeight) {
        ::Layer.jinit_Layer_2.call(this, 0, 0);
        this.initFields_AllBinaryTiledLayer();
        this.dataId = dataId;
        this.setLayerWidth_1(width);
        this.setLayerHeight_1(height);
        ::Layer.setPosition_3.call(this, 0, 0, 0);
        this.cellWidth = cellWidth;
        this.cellHeight = cellHeight;
        this.halfWidth = ((this.getWidth_0() >> (1 & 31)));
        this.halfHeight = ((this.getHeight_0() >> (1 & 31)));
        this.halfCellWidth = ((cellWidth >> (1 & 31)));
        this.halfCellHeight = ((cellHeight >> (1 & 31)));
        return this;
    }
    

    function setCells_1(mapTwoDArray) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Start: r: ");
        stringBuffer.appendint_1(mapTwoDArray.len());
        stringBuffer.append_1(" c: ");
        stringBuffer.appendint_1(mapTwoDArray[0].len());
        stringBuffer.append_1(" rows: ");
        stringBuffer.appendint_1(this.getRows_0());
        stringBuffer.append_1(" columns: ");
        stringBuffer.appendint_1(this.getColumns_0());
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "setCells");
        local rows = this.getRows_0();
        local columns = this.getColumns_0();
        for (local col = 0; (col < columns); col++) {
            for (local row = 0; (row < rows); row++) {
                this.setCell_3(col, row, mapTwoDArray[row][col]);
            }
        }
    }
    

    function updateCells_3(mapTwoDArray, fromTileId, toTileId) {
        local rows = this.getRows_0();
        local columns = this.getColumns_0();
        for (local col = 0; (col < columns); col++) {
            for (local row = 0; (row < rows); row++) {
                if ((fromTileId == mapTwoDArray[row][col])) {
                    mapTwoDArray[row][col] = toTileId;
                    this.setCell_3(col, row, mapTwoDArray[row][col]);
                }
            }
        }
    }
    

    function getName_0() {
        return ::jcall(::jgetclass(this), "getName_0");
    }
    

    function paint_1(graphics) {
    }
    

    function paintThreed_1(graphics) {
    }
    

    function getX2_0() {
        return (this.x + this.getWidth_0());
    }
    

    function getY2_0() {
        return (this.y + this.getHeight_0());
    }
    

    function getZ2_0() {
        return ::jint(((this.z + this.getDepth_0())));
    }
    

    function getCellWidth_0() {
        return this.cellWidth;
    }
    

    function getCellHeight_0() {
        return this.cellHeight;
    }
    

    function getCell_2(col, row) {
        return ::jint(-1);
    }
    

    function getColumns_0() {
        return ::jint(-1);
    }
    

    function getRows_0() {
        return ::jint(-1);
    }
    

    function setCell_3(col, row, tileIndex) {
    }
    

    function getHalfWidth_0() {
        return this.halfWidth;
    }
    

    function getHalfHeight_0() {
        return this.halfHeight;
    }
    

    function getDataId_0() {
        return this.dataId;
    }
    

    function getHalfCellWidth_0() {
        return this.halfCellWidth;
    }
    

    function getHalfCellHeight_0() {
        return this.halfCellHeight;
    }
    

    function isOnTileLayer_2(column, row) {
        if (((((this.getColumns_0() > column) && (this.getRows_0() > row)) && (row >= 0)) && (column >= 0))) {
            return true;
        } else {
            return false;
        }
    }
    

    function getAnimatedTile_1(animationTileIndex) {
        return animationTileIndex;
    }
}



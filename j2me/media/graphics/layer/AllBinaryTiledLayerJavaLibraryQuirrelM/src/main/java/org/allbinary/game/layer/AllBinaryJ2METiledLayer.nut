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

::AllBinaryJ2METiledLayer <- class(::AllBinaryTiledLayer) {
    static jclassname = "AllBinaryJ2METiledLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    tiledLayerP = null;
    debugColor = 0;
    font2 = null;

    function initFields_AllBinaryJ2METiledLayer() {
        ;
        ;
        this.font2 = ::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_PLAIN(), 4);
    }
    

    function jinit_AllBinaryJ2METiledLayer_4(dataId, tiledLayer, mapTwoDArray, debugColor) {
        ::AllBinaryTiledLayer.jinit_AllBinaryTiledLayer_5.call(this, dataId, tiledLayer.getWidth_0(), tiledLayer.getHeight_0(), tiledLayer.getCellWidth_0(), tiledLayer.getCellHeight_0());
        this.initFields_AllBinaryJ2METiledLayer();
        this.tiledLayerP = tiledLayer;
        this.debugColor = debugColor;
        this.setCells_1(mapTwoDArray);
        return this;
    }
    

    function paint_1(graphics) {
        this.tiledLayerP.paint_1(graphics);
    }
    

    function paintDebug_1(graphics) {
        local font = graphics.getFont_0();
        graphics.setFont_1(this.font2);
        graphics.setColor_1(this.debugColor);
        local x = this.tiledLayerP.getX_0();
        local y = this.tiledLayerP.getY_0();
        local firstColumn = 0;
        local firstRow = 0;
        local totalColumns = this.tiledLayerP.getColumns_0();
        local totalRows = this.tiledLayerP.getRows_0();
        local x0 = x;
        local tile = 0;
        local tileHeight = this.tiledLayerP.getCellHeight_0();
        local tileWidth = this.tiledLayerP.getCellWidth_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        for (local rowIndex = firstRow; (rowIndex < totalRows); rowIndex++, y = ::jint(y + tileHeight)) {
            x = x0;
            for (local columnIndex = firstColumn; (columnIndex < totalColumns); columnIndex++, x = ::jint(x + tileWidth)) {
                tile = this.tiledLayerP.getCell_2(columnIndex, rowIndex);
                if ((tile < 0)) {
                    tile = this.tiledLayerP.getAnimatedTile_1(tile);
                }
                if ((tile == 0)) {
                    continue;
                }
                tile -= (tile != -2147483648 ? 1 : -4294967295);
                stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                graphics.drawString_4(::jcall(stringMaker.appendint_1(columnIndex).append_1(commonSeps.COMMA).appendint_1(rowIndex).append_1(commonSeps.COLON).appendint_1(tile), "toString_0"), ::jint(x + 5), ::jint(y + 10), 0);
            }
        }
        graphics.setFont_1(font);
    }
    

    function moveDXY_2(dx, dy) {
        this.tiledLayerP.move_2(dx, dy);
        ::AllBinaryTiledLayer.moveDXY_2.call(this, ::jint(-dx), ::jint(-dy));
    }
    

    function setPosition_3(x, y, z) {
        this.tiledLayerP.setPosition_2(x, y);
        ::AllBinaryTiledLayer.setPosition_3.call(this, ::jint(-x), ::jint(-y), z);
    }
    

    function getTiledLayer_0() {
        return this.tiledLayerP;
    }
    

    function getCellWidth_0() {
        return this.tiledLayerP.getCellWidth_0();
    }
    

    function getCellHeight_0() {
        return this.tiledLayerP.getCellHeight_0();
    }
    

    function getCell_2(col, row) {
        return this.tiledLayerP.getCell_2(col, row);
    }
    

    function getColumns_0() {
        return this.tiledLayerP.getColumns_0();
    }
    

    function getRows_0() {
        return this.tiledLayerP.getRows_0();
    }
    

    function setCell_3(col, row, index) {
        this.tiledLayerP.setCell_3(col, row, index);
    }
    

    function getAnimatedTile_1(animationTileIndex) {
        return this.tiledLayerP.getAnimatedTile_1(animationTileIndex);
    }
}



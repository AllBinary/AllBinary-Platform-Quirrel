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

::TileLayerItem <- class(::ABCustomItem) {
    static jclassname = "TileLayerItem";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ABCustomItemInterface ";
    tiledLayer = null;

    function initFields_TileLayerItem() {
        ;
    }
    

    function jinit_TileLayerItem_6(label, tiledLayer, layout, altText, backgroundBasicColor, foregroundBasicColor) {
        ::ABCustomItem.jinit_ABCustomItem_3.call(this, label, backgroundBasicColor, foregroundBasicColor);
        this.initFields_TileLayerItem();
        this.tiledLayer = tiledLayer;
        return this;
    }
    

    function setOwner_1(owner) {
    }
    

    function getMinimumWidth_0() {
        return this.tiledLayer.getWidth_0();
    }
    

    function getMinimumHeight_0() {
        return this.tiledLayer.getHeight_0();
    }
    

    function getMinContentHeight_0() {
        return this.tiledLayer.getHeight_0();
    }
    

    function getMinContentWidth_0() {
        return this.tiledLayer.getWidth_0();
    }
    

    function getPrefContentHeight_1(width) {
        return this.tiledLayer.getHeight_0();
    }
    

    function getPrefContentWidth_1(height) {
        return this.tiledLayer.getWidth_0();
    }
    

    function paintXY_3(graphics, x, y) {
        this.tiledLayer.setPosition_3(x, y, this.tiledLayer.getZP_0());
        this.tiledLayer.paint_1(graphics);
    }
    

    function paintUnselected_3(graphics, x, y) {
    }
    

    function getLabel_0() {
        return ::ABCustomItem.getLabel_0.call(this);
    }
}



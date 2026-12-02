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
// package org.allbinary.game.view

::TileLayerPositionIntoViewPosition <- class(::ViewPosition) {
    static jclassname = "TileLayerPositionIntoViewPosition";
    static jpackage = "org.allbinary.game.view";
    static jinterfaces = " ";
    tiledLayer = null;

    function initFields_TileLayerPositionIntoViewPosition() {
        this.tiledLayer = ::NullLayer.getInstance_0();
    }
    

    function jinit_TileLayerPositionIntoViewPosition_0() {
        ::ViewPosition.jinit_ViewPosition_3.call(this, 0, 0, 0);
        this.initFields_TileLayerPositionIntoViewPosition();
        return this;
    }
    

    function getX_0() {
        return (::ViewPosition.getX_0.call(this) - this.tiledLayer.getXP_0());
    }
    

    function getY_0() {
        return (::ViewPosition.getY_0.call(this) - this.tiledLayer.getYP_0());
    }
    

    function getZ_0() {
        return (::ViewPosition.getZ_0.call(this) - this.tiledLayer.getZP_0());
    }
    

    function setTiledLayer_1(tiledLayer) {
        this.tiledLayer = tiledLayer;
    }
}



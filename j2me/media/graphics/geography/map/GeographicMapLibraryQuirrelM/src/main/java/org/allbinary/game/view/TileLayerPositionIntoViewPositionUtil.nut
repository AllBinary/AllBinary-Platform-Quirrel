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
// package org.allbinary.game.view

::TileLayerPositionIntoViewPositionUtil <- class(::JObject) {
    static jclassname = "TileLayerPositionIntoViewPositionUtil";
    static jpackage = "org.allbinary.game.view";
    static jinterfaces = " ";

    function initFields_TileLayerPositionIntoViewPositionUtil() {
    }

    function jinit_TileLayerPositionIntoViewPositionUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TileLayerPositionIntoViewPositionUtil();
        return this;
    }
    

    function init_2(gameCanvasInterface, viewPosition) {
        local geographicMapCompositeInterface = gameCanvasInterface.getLayerManager_0();
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        local tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        viewPosition.setTiledLayer_1(tiledLayer);
    }
}



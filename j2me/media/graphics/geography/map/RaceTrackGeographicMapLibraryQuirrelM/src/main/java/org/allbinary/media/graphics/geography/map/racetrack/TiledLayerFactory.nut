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
// package org.allbinary.media.graphics.geography.map.racetrack

::TiledLayerFactory <- class(::JObject) {
    static jclassname = "TiledLayerFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";

    function initFields_TiledLayerFactory() {
    }

    function jinit_TiledLayerFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TiledLayerFactory();
        return this;
    }
    

    function getInstance_1(raceTrackData) {
        local mapArray = raceTrackData.getMapArray_0();
        return ::TiledLayer().jinit_TiledLayer_5(mapArray[0].len(), mapArray.len(), raceTrackData.getTileSetImage_0(), raceTrackData.getCellWidth_0(), raceTrackData.getCellHeight_0());
    }
    

    function getMiniInstance_1(raceTrackData) {
        local mapArray = raceTrackData.getMapArray_0();
        return ::TiledLayer().jinit_TiledLayer_5(mapArray[0].len(), mapArray.len(), raceTrackData.getMiniTileSetImage_0(), raceTrackData.getMiniCellWidth_0(), raceTrackData.getMiniCellHeight_0());
    }
}



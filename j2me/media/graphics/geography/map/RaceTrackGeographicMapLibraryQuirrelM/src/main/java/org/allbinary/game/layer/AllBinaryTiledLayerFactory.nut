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
// package org.allbinary.game.layer

::AllBinaryTiledLayerFactory <- class(::JObject) {
    static jclassname = "AllBinaryTiledLayerFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " AllBinaryTiledLayerFactoryInterface ";

    function initFields_AllBinaryTiledLayerFactory() {
    }

    function jinit_AllBinaryTiledLayerFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinaryTiledLayerFactory();
        return this;
    }
    

    function getInstance_2(raceTrackInfo, raceTrackData) {
        local allbinaryTiledLayer = null;
        local tiledLayer = ::TiledLayerFactory().jinit_TiledLayerFactory_0().getInstance_1(raceTrackData);
        allbinaryTiledLayer = ::AllBinaryJ2METiledLayer().jinit_AllBinaryJ2METiledLayer_4(raceTrackData.getId_0(), tiledLayer, raceTrackData.getMapArray_0(), ::jcall(::BasicColorFactory.getInstance_0().RED, "intValue_0"));
        allbinaryTiledLayer.setCells_1(raceTrackData.getMapArray_0());
        return allbinaryTiledLayer;
    }
    

    function getMiniInstance_1(raceTrackData) {
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        local tiledLayer = ::TiledLayerFactory().jinit_TiledLayerFactory_0().getMiniInstance_1(raceTrackData);
        local allbinaryTiledLayer = ::AllBinaryJ2METiledLayer().jinit_AllBinaryJ2METiledLayer_4(smallIntegerSingletonFactory.getAt_1(::jint(::jint(::jcall(raceTrackData.getId_0(), "intValue_0") + 100) + 1)), tiledLayer, raceTrackData.getMapArray_0(), ::jcall(::BasicColorFactory.getInstance_0().RED, "intValue_0"));
        allbinaryTiledLayer.setCells_1(raceTrackData.getMapArray_0());
        return allbinaryTiledLayer;
    }
}



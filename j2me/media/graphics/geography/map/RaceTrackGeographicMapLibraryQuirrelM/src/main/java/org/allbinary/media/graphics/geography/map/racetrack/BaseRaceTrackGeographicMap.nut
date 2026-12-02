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

::BaseRaceTrackGeographicMap <- class(::BasicGeographicMap) {
    static jclassname = "BaseRaceTrackGeographicMap";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " RaceTrackGeographicMapInterface ";
    logUtil = null;
    raceTrackInfo = null;
    raceTrackData = null;
    miniGeographicMap = null;

    function initFields_BaseRaceTrackGeographicMap() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_BaseRaceTrackGeographicMap_7(raceTrackInfo, raceTrackData, tiledLayer, miniGeographicMap, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory) {
        ::BasicGeographicMap.jinit_BasicGeographicMap_9.call(this, raceTrackInfo.getId_0(), ::jcall(raceTrackInfo, "getName_0"), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray_0(), tiledLayer, raceTrackInfo.getForegroundBasicColor_0(), raceTrackInfo.getBackgroundBasicColor_0(), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory);
        this.initFields_BaseRaceTrackGeographicMap();
        this.raceTrackInfo = raceTrackInfo;
        this.raceTrackData = raceTrackData;
        this.miniGeographicMap = miniGeographicMap;
        local miniTiledLayer = this.miniGeographicMap.getAllBinaryTiledLayer_0();
        if ((miniTiledLayer.getColumns_0() != this.getGeographicMapCellPositionFactory_0().getColumns_0())) {
            local error_ = ::jcall(::StringMaker().jinit_StringMaker_0().append_1("RaceTrackMap has incorrect Mini Map columns: ").appendint_1(miniTiledLayer.getColumns_0()).append_1(" != ").appendint_1(this.getGeographicMapCellPositionFactory_0().getColumns_0()), "toString_0");
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            throw ::Exception().jinit_Exception_1(error_);
        }
        if ((miniTiledLayer.getRows_0() != this.getGeographicMapCellPositionFactory_0().getRows_0())) {
            local error_ = "RaceTrackMap has incorrect Mini Map rows";
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            throw ::Exception().jinit_Exception_1(error_);
        }
        return this;
    }
    

    function getRaceTrackInfo_0() {
        return this.raceTrackInfo;
    }
    

    function setRaceTrackInfo_1(aRaceTrackInfo) {
        this.raceTrackInfo = aRaceTrackInfo;
    }
    

    function setMiniBasicGeographicMap_1(miniBasicGeographicMap) {
        this.miniGeographicMap = miniBasicGeographicMap;
    }
    

    function getMiniBasicGeographicMap_0() {
        return this.miniGeographicMap;
    }
    

    function getRaceTrackData_0() {
        return this.raceTrackData;
    }
    

    function setRaceTrackData_1(raceTrackData) {
        this.raceTrackData = raceTrackData;
    }
    

    function getId_0() {
        return ::BasicGeographicMap.getId_0.call(this);
    }
    

    function getName_0() {
        return ::BasicGeographicMap.getName_0.call(this);
    }
    

    function reset_0() {
        ::BasicGeographicMap.reset_0.call(this);
    }
    

    function getAllBinaryTiledLayer_0() {
        return ::BasicGeographicMap.getAllBinaryTiledLayer_0.call(this);
    }
    

    function getCellTypeFromMapCellTypeInt_1(cellTypeId) {
        return ::BasicGeographicMap.getCellTypeFromMapCellTypeInt_1.call(this, cellTypeId);
    }
    

    function getCellTypeAt_1(cellPosition) {
        return ::BasicGeographicMap.getCellTypeAt_1.call(this, cellPosition);
    }
    

    function getForegroundBasicColor_0() {
        return ::BasicGeographicMap.getForegroundBasicColor_0.call(this);
    }
    

    function getBackgroundBasicColor_0() {
        return ::BasicGeographicMap.getBackgroundBasicColor_0.call(this);
    }
}



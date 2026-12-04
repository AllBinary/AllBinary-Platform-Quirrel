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

::RaceTrackGeographicMap <- class(::BaseRaceTrackGeographicMap) {
    static jclassname = "RaceTrackGeographicMap";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    customMapGenerator = null;

    function initFields_RaceTrackGeographicMap() {
        ;
    }
    

    function jinit_RaceTrackGeographicMap_7(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory, customMapGeneratorBaseFactory) {
        ::BaseRaceTrackGeographicMap.jinit_BaseRaceTrackGeographicMap_7.call(this, raceTrackInfo, raceTrackData, tiledLayerFactoryInterface.getInstance_2(raceTrackInfo, raceTrackData), ::BasicGeographicMapFactory().jinit_BasicGeographicMapFactory_0().getInstance_5(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory);
        this.initFields_RaceTrackGeographicMap();
        this.customMapGenerator = customMapGeneratorBaseFactory.create_1(this);
        return this;
    }
    

    function getCustomMapGenerator_0() {
        return this.customMapGenerator;
    }
    

    function isValid_1(geographicMapCellPosition) {
        local customMapArray = this.customMapGenerator.getCustomMapArray_0();
        if ((geographicMapCellPosition.getColumn_0() >= customMapArray[0].len())) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Column: ");
            stringBuffer.appendint_1(::jint(geographicMapCellPosition.getColumn_0()));
            stringBuffer.append_1(" not in: ");
            stringBuffer.appendint_1(customMapArray[0].len());
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
            if ((geographicMapCellPosition.getColumn_0() == customMapArray[0].len())) {
                return true;
            } else {
                return false;
            }
        } else if ((geographicMapCellPosition.getRow_0() > customMapArray.len())) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Row: ");
            stringBuffer.appendint_1(::jint(geographicMapCellPosition.getRow_0()));
            stringBuffer.append_1(" not in: ");
            stringBuffer.appendint_1(customMapArray.len());
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
            if ((geographicMapCellPosition.getRow_0() == customMapArray.len())) {
                return true;
            } else {
                return false;
            }
        }
        return true;
    }
}



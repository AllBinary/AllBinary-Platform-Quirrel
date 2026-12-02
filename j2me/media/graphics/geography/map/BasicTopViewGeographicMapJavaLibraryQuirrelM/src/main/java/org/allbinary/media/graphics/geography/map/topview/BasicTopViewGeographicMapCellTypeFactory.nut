/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media.graphics.geography.map.topview

::BasicTopViewGeographicMapCellTypeFactory <- class(::GeographicMapCellTypeFactory) {
    static jclassname = "BasicTopViewGeographicMapCellTypeFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.topview";
    static jinterfaces = " ";
    BLOCK_CELL_TYPE = null;
    OFF_MAP_CELL_TYPE = null;
    FLOOR_CELL_TYPE = null;
    DOOR_CELL_TYPE = null;
    STAIRS_UP_CELL_TYPE = null;
    STAIRS_DOWN_CELL_TYPE = null;
    OTHER_CELL_TYPE = null;
    maxTileId = 0;

    function initFields_BasicTopViewGeographicMapCellTypeFactory() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_BasicTopViewGeographicMapCellTypeFactory_2(tileTypeToTileIdsMap, maxTileId) {
        ::GeographicMapCellTypeFactory.jinit_GeographicMapCellTypeFactory_0.call(this);
        this.initFields_BasicTopViewGeographicMapCellTypeFactory();
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        this.maxTileId = maxTileId;
        local basicTopViewGeographicMapStrings = ::BasicTopViewGeographicMapStrings.getInstance_0();
        local geographicMapCellTypeFactory = ::GeographicMapCellTypeFactory.getInstance_0();
        local geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray_0();
        local type_ = 0;
        if ((geographicMapCellTypeArray[type_] == null)) {
            ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4(::CommonStrings.getInstance_0().UNKNOWN, type_, 999, 0);
        } else {
        }
        local BLOCK_CELL_TYPE = ::BasicTopViewGeographicMapCellType.createType_3(basicTopViewGeographicMapStrings.DEFAULT, 1, 1);
        local OFF_MAP_CELL_TYPE = BLOCK_CELL_TYPE;
        local FLOOR_CELL_TYPE = BLOCK_CELL_TYPE;
        local DOOR_CELL_TYPE = BLOCK_CELL_TYPE;
        local STAIRS_UP_CELL_TYPE = BLOCK_CELL_TYPE;
        local STAIRS_DOWN_CELL_TYPE = BLOCK_CELL_TYPE;
        local OTHER_CELL_TYPE = BLOCK_CELL_TYPE;
        local keyArray = ::HashtableUtil.getInstance_0().getKeysAsArray_1(tileTypeToTileIdsMap);
        local size = keyArray.len();
        local idsWithTypeList = null;
        local key = null;
        local basicPlatormGeographicMapCellType = null;
        for (local index = 0; (index < size); index++) {
            key = keyArray[index];
            idsWithTypeList = tileTypeToTileIdsMap.get_1(key);
            if (::jcall(key, "equals_1", basicTopViewGeographicMapStrings.WALL)) {
                basicPlatormGeographicMapCellType = ::BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.WALL, idsWithTypeList, 1000);
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (::jcall(key, "equals_1", basicTopViewGeographicMapStrings.OFF_MAP)) {
                basicPlatormGeographicMapCellType = ::BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.OFF_MAP, idsWithTypeList, 1001);
                OFF_MAP_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (::jcall(key, "equals_1", basicTopViewGeographicMapStrings.FLOOR)) {
                basicPlatormGeographicMapCellType = ::BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.FLOOR, idsWithTypeList, 1);
                FLOOR_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (::jcall(key, "equals_1", basicTopViewGeographicMapStrings.DOOR)) {
                basicPlatormGeographicMapCellType = ::BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.DOOR, idsWithTypeList, 1);
                DOOR_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (::jcall(key, "equals_1", basicTopViewGeographicMapStrings.STAIRS_UP)) {
                basicPlatormGeographicMapCellType = ::BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.STAIRS_UP, idsWithTypeList, 1);
                STAIRS_UP_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (::jcall(key, "equals_1", basicTopViewGeographicMapStrings.STAIRS_DOWN)) {
                basicPlatormGeographicMapCellType = ::BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.STAIRS_DOWN, idsWithTypeList, 1);
                STAIRS_DOWN_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (::jcall(key, "equals_1", basicTopViewGeographicMapStrings.OTHER)) {
                basicPlatormGeographicMapCellType = ::BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.OTHER, idsWithTypeList, 1);
                OTHER_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
        }
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE;
        this.OFF_MAP_CELL_TYPE = OFF_MAP_CELL_TYPE;
        this.FLOOR_CELL_TYPE = FLOOR_CELL_TYPE;
        this.DOOR_CELL_TYPE = DOOR_CELL_TYPE;
        this.STAIRS_UP_CELL_TYPE = STAIRS_UP_CELL_TYPE;
        this.STAIRS_DOWN_CELL_TYPE = STAIRS_DOWN_CELL_TYPE;
        this.OTHER_CELL_TYPE = OTHER_CELL_TYPE;
        type_ = ::jint(this.maxTileId - 1);
        if ((geographicMapCellTypeArray[type_] == null)) {
            ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4(commonStrings.START, type_, 1, 0);
        } else {
        }
        type_ = ::jint(this.maxTileId - 2);
        if ((geographicMapCellTypeArray[type_] == null)) {
            ::RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4(commonStrings.START, type_, 1, 0);
        } else {
        }
        return this;
    }
    

    function getStartType_0() {
        return ::jint(this.maxTileId - 1);
    }
    

    function getEndType_0() {
        return ::jint(this.maxTileId - 2);
    }
    

    function getEmptyType_0() {
        return this.FLOOR_CELL_TYPE.getTypes_0()[0];
    }
    

    function isPath_1(cellType) {
        if (this.FLOOR_CELL_TYPE.isType_1(cellType)) {
            return true;
        }
        return false;
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1("key: WALL/BLOCK_CELL_TYPE: ").append_1(::jcall(this.BLOCK_CELL_TYPE, "toString_0")).append_1("key: FLOOR_CELL_TYPE: ").append_1(::jcall(this.FLOOR_CELL_TYPE, "toString_0")).append_1("key: OTHER_CELL_TYPE: ").append_1(::jcall(this.OTHER_CELL_TYPE, "toString_0")).append_1("key: OFF_MAP_CELL_TYPE: ").append_1(::jcall(this.OFF_MAP_CELL_TYPE, "toString_0")).append_1("key: DOOR_CELL_TYPE: ").append_1(::jcall(this.DOOR_CELL_TYPE, "toString_0")).append_1("key: STAIRS_DOWN_CELL_TYPE: ").append_1(::jcall(this.STAIRS_DOWN_CELL_TYPE, "toString_0")).append_1("key: STAIRS_UP_CELL_TYPE: ").append_1(::jcall(this.STAIRS_UP_CELL_TYPE, "toString_0")), "toString_0");
    }
}



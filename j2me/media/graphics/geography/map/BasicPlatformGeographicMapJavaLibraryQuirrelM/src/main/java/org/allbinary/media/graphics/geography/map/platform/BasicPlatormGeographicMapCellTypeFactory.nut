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
// package org.allbinary.media.graphics.geography.map.platform

::BasicPlatormGeographicMapCellTypeFactory <- class(::GeographicMapCellTypeFactory) {
    static jclassname = "BasicPlatormGeographicMapCellTypeFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.platform";
    static jinterfaces = " ";
    enumerationUtil = null;
    BLOCK_CELL_TYPE = null;
    JUMP_THRU_CELL_TYPE = null;
    LADDER_CELL_TYPE = null;
    maxTileId = 0;

    function initFields_BasicPlatormGeographicMapCellTypeFactory() {
        this.enumerationUtil = ::EnumerationUtil.getInstance_0();
        ;
        ;
        ;
        ;
    }
    

    function jinit_BasicPlatormGeographicMapCellTypeFactory_2(tileTypeToTileIdsMap, maxTileId) {
        ::GeographicMapCellTypeFactory.jinit_GeographicMapCellTypeFactory_0.call(this);
        this.initFields_BasicPlatormGeographicMapCellTypeFactory();
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3(commonStrings.START, this, commonStrings.INIT);
        this.maxTileId = maxTileId;
        ::GeographicMapCellType().jinit_GeographicMapCellType_2(0, 0);
        local BLOCK_CELL_TYPE = ::BasicPlatormGeographicMapCellType.createType_1(1);
        local JUMP_THRU_CELL_TYPE = BLOCK_CELL_TYPE;
        local LADDER_CELL_TYPE = BLOCK_CELL_TYPE;
        local PLATFORM = "Platform";
        local JUMP_TRHU = "JumpThru";
        local LADDER = "Ladder";
        local enumeration = tileTypeToTileIdsMap.keys_0();
        local idsWithTypeList = null;
        local key = null;
        local basicPlatormGeographicMapCellType = null;
        while (this.enumerationUtil.hasMoreElements_1(enumeration)) {
            key = this.enumerationUtil.nextElement_1(enumeration);
            this.logUtil.putF_3(key, this, commonStrings.INIT);
            idsWithTypeList = tileTypeToTileIdsMap.get_1(key);
            basicPlatormGeographicMapCellType = ::BasicPlatormGeographicMapCellType().jinit_BasicPlatormGeographicMapCellType_1(idsWithTypeList);
            if (::jcall(key, "equals_1", PLATFORM)) {
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            if (::jcall(key, "equals_1", JUMP_TRHU)) {
                JUMP_THRU_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            if (::jcall(key, "equals_1", LADDER)) {
                LADDER_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
        }
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE;
        this.JUMP_THRU_CELL_TYPE = JUMP_THRU_CELL_TYPE;
        this.LADDER_CELL_TYPE = LADDER_CELL_TYPE;
        ::GeographicMapCellType().jinit_GeographicMapCellType_2(::jint(this.maxTileId - 1), 0);
        ::GeographicMapCellType().jinit_GeographicMapCellType_2(::jint(this.maxTileId - 2), 0);
        return this;
    }
    

    function getStartType_0() {
        return ::jint(this.maxTileId - 1);
    }
    

    function getEndType_0() {
        return ::jint(this.maxTileId - 2);
    }
    

    function getEmptyType_0() {
        return 0;
    }
    

    function isPath_1(cellType) {
        if ((cellType.getType_0() == 0)) {
            return true;
        }
        return false;
    }
}



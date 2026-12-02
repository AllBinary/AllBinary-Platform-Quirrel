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
// package org.allbinary.game.behavior.topview

::GeographicMapTopViewGameLayerBehavior2 <- class(::GeographicMapTopViewLayerBehavior) {
    static jclassname = "GeographicMapTopViewGameLayerBehavior2";
    static jpackage = "org.allbinary.game.behavior.topview";
    static jinterfaces = " ";
    gravityUtil = null;
    geographicMapBehavior = null;
    autoStepBlocks = false;
    offsetY = 0;
    previousGeographicMapCellPosition = null;

    function initFields_GeographicMapTopViewGameLayerBehavior2() {
        this.gravityUtil = ::GravityUtil.getInstance_0();
        this.geographicMapBehavior = ::MultiGeographicMapBehavior().jinit_MultiGeographicMapBehavior_0();
        ;
        ;
        this.previousGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
    }
    

    function jinit_GeographicMapTopViewGameLayerBehavior2_3(maxGravityActionIndex, autoStepBlocks, offsetY) {
        ::GeographicMapTopViewLayerBehavior.jinit_GeographicMapTopViewLayerBehavior_1.call(this, maxGravityActionIndex);
        this.initFields_GeographicMapTopViewGameLayerBehavior2();
        this.autoStepBlocks = autoStepBlocks;
        this.offsetY = offsetY;
        return this;
    }
    

    function gravity_4(velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
        if ((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            this.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
            local hasSolidBlock = this.hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                this.gravityUtil.process_2(velocityProperties, this.gravityUtil.GAME_GRAVITY_VELOCITY);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity_0();
                this.gravity_0();
            } else {
            }
        }
    }
    

    function getPositionTopLeft_4(geographicMapInterfaceArray, layer, x, y) {
        local xCellPosition = ::jint(layer.getXP_0() + ::jint(-x));
        local yCellPosition = ::jint(layer.getYP_0() + ::jint(-y));
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition);
    }
    

    function getPositionTopRight_4(geographicMapInterfaceArray, layer, x, y) {
        local xCellPosition = ::jint(::jint(layer.getXP_0() + ::jint(-x)) + layer.getWidth_0());
        local yCellPosition = ::jint(layer.getYP_0() + ::jint(-y));
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition);
    }
    

    function getPositionBottomLeft_4(geographicMapInterfaceArray, layer, x, y) {
        local xCellPosition = ::jint(layer.getXP_0() + ::jint(-x));
        local yCellPosition = ::jint(::jint(layer.getYP_0() + ::jint(-y)) + layer.getHeight_0());
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition);
    }
    

    function getPositionBottomRight_4(geographicMapInterfaceArray, layer, x, y) {
        local xCellPosition = ::jint(::jint(layer.getXP_0() + ::jint(-x)) + layer.getWidth_0());
        local yCellPosition = ::jint(::jint(layer.getYP_0() + ::jint(-y)) + layer.getHeight_0());
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition);
    }
    

    function getLeftPosition_2(geographicMapInterfaceArray, layer) {
        local xCellPosition = layer.getXP_0();
        local yCellPosition = ::jint(layer.getYP_0() + layer.getHeight_0());
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition);
    }
    

    function getRightPosition_2(geographicMapInterfaceArray, layer) {
        local xCellPosition = ::jint(layer.getXP_0() + layer.getWidth_0());
        local yCellPosition = ::jint(layer.getYP_0() + layer.getHeight_0());
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition);
    }
    

    function getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        local geographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        local topLeftGeographicMapCellPosition = this.getPositionTopLeft_4(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, topLeftGeographicMapCellPosition, velocityProperties, layer);
        if ((geographicMapCellPosition == ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        }
        local topRightGeographicMapCellPosition = this.getPositionTopRight_4(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, topRightGeographicMapCellPosition, velocityProperties, layer);
        if ((geographicMapCellPosition == ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        }
        local bottomLeftGeographicMapCellPosition = this.getPositionBottomLeft_4(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomLeftGeographicMapCellPosition, velocityProperties, layer);
        if ((geographicMapCellPosition == ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        }
        local bottomRightGeographicMapCellPosition = this.getPositionBottomRight_4(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomRightGeographicMapCellPosition, velocityProperties, layer);
        if ((geographicMapCellPosition == ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
        } else {
        }
        return geographicMapCellPosition;
    }
    

    function getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer) {
        if ((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            local possibleStepGeographicMapCellPosition = geographicMapCellPosition;
            local tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer_0();
            if (((((possibleStepGeographicMapCellPosition.getColumn_0() > 0) && (possibleStepGeographicMapCellPosition.getRow_0() > 0)) && (possibleStepGeographicMapCellPosition.getColumn_0() < tiledLayer.getColumns_0())) && (possibleStepGeographicMapCellPosition.getRow_0() < tiledLayer.getRows_0()))) {
                this.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
                local hasSolidBlock = this.hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray);
                local hasOffMap = this.isOffMap_2(geographicMapInterfaceArray, geographicMapCellTypeArray);
                if ((hasSolidBlock || hasOffMap)) {
                    this.previousGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
                    return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
                } else {
                    this.previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition;
                    return possibleStepGeographicMapCellPosition;
                }
            }
        } else {
        }
        this.previousGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
    }
    

    function moveAndLand_7(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y) {
        if ((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            local topViewCharacterInterface = (layer);
            topViewCharacterInterface.terrainMove_4(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
    }
    

    function move_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        local geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        this.moveAndLand_7(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if ((geographicMapCellPosition == ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            return false;
        } else {
            return true;
        }
    }
    

    function left_4(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
        local geographicMapCellPosition = this.getLeftPosition_2(geographicMapInterfaceArray, layer);
        if ((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            local possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0().getAt_2(geographicMapCellPosition.getColumn_0(), ::jint(geographicMapCellPosition.getRow_0() - 1));
            this.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            local hasSolidBlock = this.hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    local topViewCharacterInterface = (layer);
                    topViewCharacterInterface.leftp_0();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
                }
            } else {
                local topViewCharacterInterface = (layer);
                topViewCharacterInterface.leftp_0();
            }
        }
    }
    

    function right_4(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
        local geographicMapCellPosition = this.getRightPosition_2(geographicMapInterfaceArray, layer);
        if ((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            local possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0().getAt_2(geographicMapCellPosition.getColumn_0(), ::jint(geographicMapCellPosition.getRow_0() - 1));
            this.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            local hasSolidBlock = this.hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    local topViewCharacterInterface = (layer);
                    topViewCharacterInterface.rightp_0();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
                }
            } else {
                local topViewCharacterInterface = (layer);
                topViewCharacterInterface.rightp_0();
            }
        }
    }
}



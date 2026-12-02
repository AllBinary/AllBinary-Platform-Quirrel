/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.input.form

::BuildingRTSFormInput <- class(::RTSFormInput) {
    static jclassname = "BuildingRTSFormInput";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " ";
    isUnitProducer = false;
    buildOnPathGameNotificationEvent = null;
    spotTakenGameNotificationEvent = null;
    selectBuildSpotGameNotificationEvent = null;
    roadCollisionGameNotificationEvent = null;
    noMoneyGameNotificationEvent = null;
    buildingCollisionGameNotificationEvent = null;
    structureToCloseCollisionGameNotificationEvent = null;
    buildingGameNotificationEvent = null;
    mapEdgeGameNotificationEvent = null;
    dropCellPositionHistory = null;

    function initFields_BuildingRTSFormInput() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.dropCellPositionHistory = ::DropCellPositionHistory.getInstance_0();
    }
    

    function jinit_BuildingRTSFormInput_2(groupInterface, isUnitProducer) {
        ::RTSFormInput.jinit_RTSFormInput_1.call(this, groupInterface);
        this.initFields_BuildingRTSFormInput();
        this.isUnitProducer = isUnitProducer;
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        local basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.buildOnPathGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().BUILD_ON_PATH, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        this.spotTakenGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().SPOT_TAKEN, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        this.selectBuildSpotGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().SELECT_BUILD_SPOT, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        this.roadCollisionGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().ROAD_COLLISION, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        this.noMoneyGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().NO_MONEY, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        this.buildingCollisionGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        this.structureToCloseCollisionGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().STRUCTURE_TO_CLOSE, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        this.buildingGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().BUILDING, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        this.mapEdgeGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().MAP_EDGE, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, ::BooleanFactory.getInstance_0().FALSE);
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        ::RTSFormInput.setAllBinaryGameLayerManager_1.call(this, allBinaryGameLayerManager);
        local geographicMapCompositeInterface = allBinaryGameLayerManager;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        this.buildOnPathGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.spotTakenGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.selectBuildSpotGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.roadCollisionGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.noMoneyGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.buildingCollisionGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.structureToCloseCollisionGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.buildingGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.mapEdgeGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
    }
    

    function processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex) {
        ::RTSFormInput.process_1.call(this, layerManager);
        this.buildFromMotionInput_4(rtsPlayerLayerInterface, layerManager, item, itemIndex);
    }
    

    function isPositionBlocked_0() {
        return this.dropCellPositionHistory.isCellPositionWithDrop_1(this.getSelectedGeographicCellPosition_0());
    }
    

    function isDemoLocked_1(item) {
        local factoryItem = item;
        local layerInterfaceFactoryInterface = factoryItem.getLayerInterfaceFactoryInterface_0();
        if ((::LockedUtil.getInstance_0().isLocked_0() && layerInterfaceFactoryInterface.isDemoLocked_0())) {
            return true;
        } else {
            return false;
        }
    }
    

    function buildFromMotionInput_4(rtsPlayerLayerInterface, layerManager, item, itemIndex) {
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3(commonStrings.START, this, "buildFromMotionInput");
        if ((layerManager == null)) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        local geographicMapCompositeInterface = layerManager;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        if (this.isDemoLocked_1(item)) {
            rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
            ::LockedFeatureNotificationUtil.getInstance_0().fireWithColor_1(geographicMapInterface.getForegroundBasicColor_0());
            return;
        }
        local geographicMapCellPosition = this.getSelectedGeographicCellPosition_0();
        if ((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            if (!this.isPositionBlocked_0()) {
                local geographicMapCellType = geographicMapInterface.getCellTypeAt_1(geographicMapCellPosition);
                local raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory_0();
                if (!raceTrackGeographicMapCellTypeFactory.isPath_1(geographicMapCellType)) {
                    if ((this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
                        this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance_3(layerManager, item, geographicMapCellPosition);
                    } else {
                        local positionedLayer = this.newUnconstructedRTSLayerInterfaceArray[itemIndex];
                        local cellPoint = geographicMapCellPosition.getPoint_0();
                        positionedLayer.setPosition_3(cellPoint.getX_0(), cellPoint.getY_0(), cellPoint.getZ_0());
                        positionedLayer.geographicMapCellPositionAreaBase.update_1(geographicMapInterface);
                    }
                    local rtsLayer = this.newUnconstructedRTSLayerInterfaceArray[itemIndex];
                    this.attemptBuild_4(rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex);
                } else {
                    rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
                    if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                        ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.buildOnPathGameNotificationEvent);
                    }
                }
            } else {
                rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                    ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.spotTakenGameNotificationEvent);
                }
            }
        } else {
            rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.selectBuildSpotGameNotificationEvent);
            }
        }
    }
    

    function attemptBuild_4(rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Layer: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", layerInterface)), "toString_0"), this, "attemptBuild");
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        local occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0();
        if (!this.isBuildAttemptValid_2(rtsPlayerLayerInterface, layerInterface)) {
            return false;
        }
        local geographicMapCellType = null;
        for (local index = ::jint(occupyList.size_0() - 1); (index >= 0); index--) {
            local geographicMapCompositeInterface = layerManager;
            local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            geographicMapCellType = geographicMapInterface.getCellTypeAt_1(occupyList.get_1(index));
            local raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory_0();
            if (raceTrackGeographicMapCellTypeFactory.isPath_1(geographicMapCellType)) {
                rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                    ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.roadCollisionGameNotificationEvent);
                }
                return false;
            }
        }
        local cost = layerInterface.getCost_0();
        local capital = rtsPlayerLayerInterface.getCapital_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Trying to Build: ");
        stringBuffer.append_1(::jcall(layerInterface, "getName_0"));
        stringBuffer.append_1(" for: $");
        stringBuffer.appendint_1(cost);
        stringBuffer.append_1(" with ");
        stringBuffer.appendint_1(capital.getTotalMoney_0());
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "attemptBuild");
        if ((cost <= capital.getTotalMoney_0())) {
            layerInterface.construct_1(rtsPlayerLayerInterface);
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
            capital.removeMoney_1(cost);
            this.add_3(rtsPlayerLayerInterface, layerManager, layerInterface);
            return true;
        } else {
            rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.noMoneyGameNotificationEvent);
            }
            return false;
        }
    }
    

    function isBuildAttemptValid_2(rtsPlayerLayerInterface, layerInterface) {
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        local occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0();
        if (this.dropCellPositionHistory.anyCellPositionWithDrop_1(occupyList)) {
            rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.buildingCollisionGameNotificationEvent);
            }
            return false;
        }
        if ((this.isUnitProducer && this.dropCellPositionHistory.anyCellPositionWithDrop_1(geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0()))) {
            rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.structureToCloseCollisionGameNotificationEvent);
            }
            return false;
        } else {
            if (this.isSurroundingCellsOffMap_1(layerInterface)) {
                rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                    ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.mapEdgeGameNotificationEvent);
                }
                return false;
            }
        }
        return true;
    }
    

    function add_3(rtsPlayerLayerInterface, layerManager, layerInterface) {
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        local occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0();
        this.dropCellPositionHistory.addAll_2(occupyList, layerInterface);
        local rtsPlayerGameInput = rtsPlayerLayerInterface.getPlayerGameInput_0();
        rtsPlayerGameInput.setSelectedRTSLayer_2(layerInterface, this.getSelectedGeographicCellPosition_0());
        layerManager.append_1(layerInterface);
        rtsPlayerLayerInterface.add_1(::BuildingSound.getInstance_0());
        if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
            ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.buildingGameNotificationEvent);
        }
    }
    

    function isSurroundingCellsOffMap_1(layerInterface) {
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        local occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0();
        local surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0();
        local occupySize = occupyList.size_0();
        local surroundSize = surroundList.size_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("occupySize: ");
        stringBuffer.appendint_1(occupySize);
        stringBuffer.append_1(" surroundSize: ");
        stringBuffer.appendint_1(surroundSize);
        stringBuffer.append_1(" surroundList: ");
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", surroundList));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "isSurroundingCellsOffMap");
        local isSurroundOffMap = false;
        if (((occupySize == 1) && (surroundSize != 8))) {
            isSurroundOffMap = true;
        } else if (((occupySize == 4) && (surroundSize != 12))) {
            isSurroundOffMap = true;
        }
        if (((occupySize == 0) || isSurroundOffMap)) {
            return true;
        } else {
            return false;
        }
    }
}



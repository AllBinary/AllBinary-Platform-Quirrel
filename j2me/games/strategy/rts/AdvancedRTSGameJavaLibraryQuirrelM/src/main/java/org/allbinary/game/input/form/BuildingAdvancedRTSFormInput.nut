/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.input.form

::BuildingAdvancedRTSFormInput <- class(::BuildingRTSFormInput) {
    static jclassname = "BuildingAdvancedRTSFormInput";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " ";
    atLeastOneHouseGameNotificationEvent = null;
    BUILD_BUILDING_RTS_LAYER_EVENT = null;

    function initFields_BuildingAdvancedRTSFormInput() {
        ;
        this.BUILD_BUILDING_RTS_LAYER_EVENT = ::RTSLayerEvent().jinit_RTSLayerEvent_1(::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER());
    }
    

    function jinit_BuildingAdvancedRTSFormInput_2(groupInterface, isUnitProducer) {
        ::BuildingRTSFormInput.jinit_BuildingRTSFormInput_2.call(this, groupInterface, isUnitProducer);
        this.initFields_BuildingAdvancedRTSFormInput();
        local basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.atLeastOneHouseGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, "Build At Least One House First", ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(2), basicColorFactory.WHITE, ::BooleanFactory.getInstance_0().FALSE);
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        ::BuildingRTSFormInput.setAllBinaryGameLayerManager_1.call(this, allBinaryGameLayerManager);
        local geographicMapCompositeInterface = allBinaryGameLayerManager;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        this.atLeastOneHouseGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
    }
    

    function isPositionBlocked_0() {
        if ((::DropCellPositionHistory.getInstance_0().isCellPositionWithDrop_1(this.getSelectedGeographicCellPosition_0()) || ::WaypointCellPositionHistory.getInstance_0().isCellPositionWithDrop_1(this.getSelectedGeographicCellPosition_0()))) {
            return true;
        } else {
            return false;
        }
    }
    

    function isBuildAttemptValid_2(rtsPlayerLayerInterface, layerInterface) {
        local advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface;
        local advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0();
        local totalHouses = advancedPlayerOwnedRTSLayers.getHouseList_0().size_0();
        if (((totalHouses < 1) && (::jcall(::jcall(layerInterface, "getName_0"), "indexOf_1", " House") < 0))) {
            rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.atLeastOneHouseGameNotificationEvent);
            }
            return false;
        }
        return ::BuildingRTSFormInput.isBuildAttemptValid_2.call(this, rtsPlayerLayerInterface, layerInterface);
    }
    

    function add_3(rtsPlayerLayerInterface, layerManager, layerInterface) {
        this.BUILD_BUILDING_RTS_LAYER_EVENT.setRtsLayer_1(layerInterface);
        ::BuildingEventHandler.getInstance_0().fireEvent_1(this.BUILD_BUILDING_RTS_LAYER_EVENT);
        if ((rtsPlayerLayerInterface).isLocalPlayer_0()) {
            ::LocalPlayerBuildingEventHandler.getInstance_0().fireEvent_1(this.BUILD_BUILDING_RTS_LAYER_EVENT);
        }
        ::BuildingRTSFormInput.add_3.call(this, rtsPlayerLayerInterface, layerManager, layerInterface);
    }
}



/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

::WaypointRTSFormInput <- class(::RTSFormInput) {
    static jclassname = "WaypointRTSFormInput";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " ";
    WAYPOINT_EVENT = null;
    dragToSpotGameNotificationEvent = null;
    spotTakenGameNotificationEvent = null;
    buildingCollisionGameNotificationEvent = null;
    roadCollisionGameNotificationEvent = null;
    newWaypointGameNotificationEvent = null;
    noMoneyGameNotificationEvent = null;
    isPrimaryWaypointCreator = false;
    stickyAssociatedRtsLayer = null;

    function initFields_WaypointRTSFormInput() {
        this.WAYPOINT_EVENT = ::RTSLayerEvent().jinit_RTSLayerEvent_1(::NullRTSLayer.staticGet_NULL_RTS_LAYER());
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.stickyAssociatedRtsLayer = ::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER();
    }
    

    function jinit_WaypointRTSFormInput_2(groupInterface, isPrimaryWaypointCreator) {
        ::RTSFormInput.jinit_RTSFormInput_1.call(this, groupInterface);
        this.initFields_WaypointRTSFormInput();
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator;
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        local basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.dragToSpotGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().DRAG_TO_SPOT, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, ::BooleanFactory.getInstance_0().FALSE);
        this.spotTakenGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().SPOT_TAKEN, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, ::BooleanFactory.getInstance_0().FALSE);
        this.buildingCollisionGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, ::BooleanFactory.getInstance_0().FALSE);
        this.roadCollisionGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().ROAD_COLLISION, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, ::BooleanFactory.getInstance_0().FALSE);
        this.newWaypointGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().NEW_WAYPOINT, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, ::BooleanFactory.getInstance_0().FALSE);
        this.noMoneyGameNotificationEvent = ::GameNotificationEvent().jinit_GameNotificationEvent_5(this, ::RTSGameStrings.getInstance_0().NO_MONEY, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, ::BooleanFactory.getInstance_0().FALSE);
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        ::RTSFormInput.setAllBinaryGameLayerManager_1.call(this, allBinaryGameLayerManager);
        local geographicMapCompositeInterface = allBinaryGameLayerManager;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        this.dragToSpotGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.spotTakenGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.buildingCollisionGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.roadCollisionGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.newWaypointGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
        this.noMoneyGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0());
    }
    

    function processAtPoint_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        ::RTSFormInput.process_1.call(this, layerManager);
        if ((this.isStickyItemSelected_0() || (associatedRtsLayer == ::CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
            if ((this.isStickyItemSelected_0() && (associatedRtsLayer == ::CollidableDestroyableDamageableLayer.getNullInstance_0()))) {
                local geographicMapCompositeInterface = layerManager;
                local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
                local allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
                local x = ::jint(point.getX_0() + allBinaryTiledLayer.getXP_0());
                local y = ::jint(point.getY_0() + allBinaryTiledLayer.getYP_0());
                local geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY_2(x, y);
                this.processCellPosition_3(rtsPlayerLayerInterface, layerManager, geographicMapCellPosition);
            } else {
                if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                    ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.dragToSpotGameNotificationEvent);
                }
            }
        } else {
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.spotTakenGameNotificationEvent);
            }
        }
    }
    

    function processCellPosition_3(rtsPlayerLayerInterface, layerManager, geographicMapCellPosition) {
        local itemIndex = this.getSelectedStickyItemIndex_0();
        if ((this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == ::CollidableDestroyableDamageableLayer.getNullInstance_0())) {
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance_3(layerManager, this.getSelectedStickyItem_0(), geographicMapCellPosition);
        } else {
            local cellPoint = geographicMapCellPosition.getPoint_0();
            local rtsLayer = this.newUnconstructedRTSLayerInterfaceArray[itemIndex];
            rtsLayer.setPosition_3(cellPoint.getX_0(), cellPoint.getY_0(), rtsLayer.getZP_0());
            local geographicMapCompositeInterface = rtsLayer.allBinaryGameLayerManagerP;
            local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            rtsLayer.geographicMapCellPositionAreaBase.update_1(geographicMapInterface);
        }
        this.attemptBuild_4(rtsPlayerLayerInterface, layerManager, this.newUnconstructedRTSLayerInterfaceArray[itemIndex], itemIndex);
    }
    

    function processStickyGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
        this.logUtil.putF_3(("Set Sticking Item: " + ::jstr(item)), this, "processSticky");
        this.setSelectedStickyItem_1(item);
        this.setSelectedStickyItemIndex_1(index);
        this.setStickyItemSelected_1(true);
        this.stickyAssociatedRtsLayer = associatedRtsLayer;
        this.getHashtable_0().put_2(::Layer.staticGet_ID(), associatedRtsLayer);
    }
    

    function attemptBuild_4(rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex) {
        this.logUtil.putF_3(("Layer: " + ::jstr(layerInterface)), this, "attemptBuild");
        if ((layerInterface == null)) {
            this.logUtil.put_4("Layer was null", this, "attemptBuild", ::Exception().jinit_Exception_0());
            return false;
        }
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        local list = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0();
        if ((::DropCellPositionHistory.getInstance_0().anyCellPositionWithDrop_1(list) || ::WaypointCellPositionHistory.getInstance_0().anyCellPositionWithDrop_1(list))) {
            rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.buildingCollisionGameNotificationEvent);
            }
            return false;
        }
        local geographicMapCompositeInterface = layerManager;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        local raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory_0();
        local geographicMapCellType = null;
        for (local index = list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            geographicMapCellType = geographicMapInterface.getCellTypeAt_1(list.get_1(index));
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
            ::WaypointCellPositionHistory.getInstance_0().addList_2(list, layerInterface);
            local geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY_2(layerInterface.getXP_0(), layerInterface.getYP_0());
            local waypointLayer = layerInterface;
            this.addWayPoint_1(waypointLayer);
            local rtsPlayerGameInput = rtsPlayerLayerInterface.getPlayerGameInput_0();
            rtsPlayerGameInput.setSelectedRTSLayer_2(layerInterface, geographicMapCellPosition);
            local advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface;
            advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0().addWaypoint_1(layerInterface);
            layerManager.append_1(layerInterface);
            local waypointAvancedRTSGameLayer = waypointLayer;
            rtsPlayerLayerInterface.add_1(waypointAvancedRTSGameLayer.getWaypointBehavior_0().getWaypoint_0().getSound_0());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.newWaypointGameNotificationEvent);
            }
            return true;
        } else {
            rtsPlayerLayerInterface.add_1(::ErrorSound.getInstance_0());
            if (!rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()) {
                ::GameNotificationEventHandler.getInstance_0().fireEvent_1(this.noMoneyGameNotificationEvent);
            }
            return false;
        }
    }
    

    function addWayPoint_1(layerInterface) {
        local stickyAssociatedAdvandedRtsLayer = this.stickyAssociatedRtsLayer;
        local list = stickyAssociatedAdvandedRtsLayer.getWaypointBehavior_0().getOwnedWaypointList_0();
        ::RTSLayerUtil.getInstance_0().destroyAndClear_1(list);
        list.add_1(layerInterface);
        if (this.isPrimaryWaypointCreator) {
            ::PrimaryWaypointHelper.getInstance_0().setWaypointLayer_1(layerInterface);
        }
        this.WAYPOINT_EVENT.setRtsLayer_1(layerInterface);
        ::WaypointEventHandlerFactory.getInstance_1(layerInterface.getGroupInterface_0()[0]).fireEvent_1(this.WAYPOINT_EVENT);
    }
}



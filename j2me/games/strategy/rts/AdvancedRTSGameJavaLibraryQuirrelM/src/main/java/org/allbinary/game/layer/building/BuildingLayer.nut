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
// package org.allbinary.game.layer.building

::BuildingLayer <- class(::AdvancedRTSGameLayer) {
    static jclassname = "BuildingLayer";
    static jpackage = "org.allbinary.game.layer.building";
    static jinterfaces = " RotationAnimationInterfaceCompositeInterface TrackingEventListenerInterface ";
    buildingLevelCost = 0;
    productivity = 0;
    efficiency = 0;
    efficiencyPerLevel = 0;
    trackingEvent = null;
    damageFloaters = null;
    damageFloatersPaintableInterface = null;
    healthBar = null;
    pathsHashtable = null;
    local_ = false;
    timeDelayHelper = null;

    function initFields_BuildingLayer() {
        this.buildingLevelCost = 0;
        this.productivity = 0;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.local_ = false;
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(3000);
    }
    

    function createSimulated_0() {
        local nullAnimationInterfaceFactoryInterface = ::NullAnimationFactory.getFactoryInstance_0();
        local nullIndexedAnimationInterfaceFactoryInterface = ::NullIndexedAnimationFactory.getFactoryInstance_0();
        return ::BuildingLayer().jinit_BuildingLayer_17(::RemoteInfo.staticGet_REMOTE_INFO(), ::SimulatedBuildingPropertiesFactory.getInstance_0(), ::AdvancedRTSProperties.createPropertiesSimulated_0(), ::GroupFactory.getInstance_0().NULL_GROUP_ARRAY, ::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING, ::Health.staticGet_NULL_HEALTH(), ::NullRTSFormInputFactory.getInstance_0(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, ::NullIndexedAnimationFactory.getFactoryInstance_0(), ::RectangleFactory.staticGet_SINGLETON(), 0, 0);
    }
    

    function jinit_BuildingLayer_17(remoteInfo, buildingPropertiesFactory, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y) {
        ::AdvancedRTSGameLayer.jinit_AdvancedRTSGameLayer_18.call(this, remoteInfo, ::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER(), advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, ::TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition_0());
        this.initFields_BuildingLayer();
        this.setCollidableInferface_1(::CollidableRTSBehavior().jinit_CollidableRTSBehavior_1(true));
        this.getWaypointBehavior_0().setWaypoint_1(::Waypoint().jinit_Waypoint_2(this, ::SelectSound.getInstance_0()));
        this.damageFloaters = buildingPropertiesFactory.getDamageFloaters_1(this);
        this.damageFloatersPaintableInterface = buildingPropertiesFactory.damageFloatersPaintableInterface;
        this.healthBar = buildingPropertiesFactory.getHealthBar_1(this);
        this.pathsHashtable = buildingPropertiesFactory.getHashtable_0();
        this.setMaxLevel_1(30);
        this.setProductivity_1(1);
        this.setEfficiency_1(this.calculateEfficiency_0());
        this.efficiencyPerLevel = buildingPropertiesFactory.getEfficiencyPerLevel_1(this);
        this.efficiency = this.efficiencyPerLevel;
        this.generateMoveOutOfBuildAreaPaths_0();
        this.trackingEvent = buildingPropertiesFactory.getTrackingEvent_1(this);
        return this;
    }
    

    function initVisibility_1(rtsPlayerLayerInterface) {
        local advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface;
        if (advancedRTSPlayerLayerInterface.isLocalPlayer_0()) {
            this.local_ = true;
            this.addVisibility_0();
        } else {
            this.local_ = false;
        }
        ::AdvancedRTSGameLayer.initVisibility_1.call(this, rtsPlayerLayerInterface);
    }
    

    function construct_1(rtsPlayerLayerInterface) {
        ::AdvancedRTSGameLayer.construct_1.call(this, rtsPlayerLayerInterface);
        ::TrackingEventHandler.getInstance_0().addListenerInterface_1(this);
    }
    

    function onMovement_1(trackingEvent) {
        try {
            local layerInterface = trackingEvent.getLayerInterface_0();
            if ((layerInterface.getGroupInterface_0()[0] != this.getGroupInterface_0()[0])) {
                layerInterface.onMovementFound_1(this.trackingEvent);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "onMovement", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function processBuiltTick_1(allBinaryLayerManager) {
        if (this.getHealthInterface_0().isDamaged_0()) {
            this.setAnimationInterface_1(this.destroyAnimationInterface);
        }
        if (!this.getHealthInterface_0().isAlive_0()) {
            if (this.isReadyForExplosion_0()) {
                local currentFrame = this.destroyAnimationInterface.getFrame_0();
                local size = ::jint(this.destroyAnimationInterface.getSize_0() - 1);
                if (((currentFrame == size) && !this.timeDelayHelper.isTimeTNT_0())) {
                    if (!this.getHealthInterface_0().isAlive_0()) {
                        this.setDestroyed_1(true);
                    }
                } else {
                    this.destroyAnimationInterface.nextFrame_0();
                }
            } else {
                this.setAnimationInterface_1(this.destroyAnimationInterface);
                ::SecondaryPlayerQueueFactory.getInstance_0().add_1(::ExplosionBasicSound.getInstance_0());
                this.shakeListener.onSmallShakeEvent_0();
                this.vibration.vibrate_3(this.duration, 0, 0);
                this.timeDelayHelper.setStartTimeTNT_0();
                this.setReadyForExplosion_1(true);
            }
        } else {
            ::AdvancedRTSGameLayer.processBuiltTick_1.call(this, allBinaryLayerManager);
        }
        this.indexedButShouldBeRotationAnimationInterface.nextFrame_0();
    }
    

    function calculateEfficiency_0() {
        return this.efficiencyPerLevel;
    }
    

    function getCost_0() {
        local total = ::RTSLayerUtil.getInstance_0().getCostExponential_1((::jint(this.getLevel_0() * this.getBuildingLevelCost_0())));
        return ::jint(total);
    }
    

    function getDowngradeCost_0() {
        local downgradeCost = ::RTSLayerUtil.getInstance_0().getCostExponential_1((::jint((::jint(this.getLevel_0() - 1)) * this.getBuildingLevelCost_0())));
        this.logUtil.putF_3(("Cost: " + ::jstr(downgradeCost)), this, "getDowngradeCost");
        return ::jint(::jint(::jint(downgradeCost) * 9) / 10);
    }
    

    function getUpgradeCost_0() {
        local upgradeCost = ::RTSLayerUtil.getInstance_0().getCostExponential_1((::jint((::jint(this.getLevel_0() + 1)) * this.getBuildingLevelCost_0())));
        return ::jint(upgradeCost);
    }
    

    function downgrade_0() {
        ::AdvancedRTSGameLayer.downgrade_0.call(this);
        this.setProductivity_1(::jint(this.getProductivity_0() - 1));
        this.setEfficiency_1(::jint(this.getEfficiency_0() - this.calculateEfficiency_0()));
        this.getHealthInterface_0().setMaxHealth_1(::jint(this.getHealthInterface_0().getMaxHealth_0() - (::jint((::jint(this.getLevel_0() + 1)) * 100))));
    }
    

    function upgrade_0() {
        ::AdvancedRTSGameLayer.upgrade_0.call(this);
        this.setProductivity_1(::jint(this.getProductivity_0() + 1));
        this.setEfficiency_1(::jint(this.getEfficiency_0() + this.calculateEfficiency_0()));
        this.getHealthInterface_0().setMaxHealth_1(::jint(this.getHealthInterface_0().getMaxHealth_0() + (::jint(this.getLevel_0() * 100))));
    }
    

    function getBuildingLevelCost_0() {
        return this.buildingLevelCost;
    }
    

    function setBuildingLevelCost_1(buildingLevelCost) {
        this.buildingLevelCost = buildingLevelCost;
    }
    

    function getProductivity_0() {
        return this.productivity;
    }
    

    function setProductivity_1(productivity) {
        this.productivity = productivity;
    }
    

    function getEfficiency_0() {
        return this.efficiency;
    }
    

    function setEfficiency_1(efficiency) {
        this.efficiency = efficiency;
    }
    

    function generateMoveOutOfBuildAreaPaths_0() {
        local occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0();
        local surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0();
        local NO_DIRECTION = ::DirectionFactory.getInstance_0().NO_DIRECTION;
        local geographicMapDirectionUtil = ::GeographicMapDirectionUtil.getInstance_0();
        local pathsList = null;
        local occupyGeographicMapCellPosition = null;
        local surroundGeographicMapCellPosition = null;
        local list = null;
        for (local index2 = ::jint(occupyList.size_0() - 1); (index2 >= 0); index2--) {
            pathsList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            occupyGeographicMapCellPosition = occupyList.get_1(index2);
            for (local index = ::jint(surroundList.size_0() - 1); (index >= 0); index--) {
                surroundGeographicMapCellPosition = surroundList.get_1(index);
                if ((geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition_2(surroundGeographicMapCellPosition, occupyGeographicMapCellPosition) != NO_DIRECTION)) {
                    list = ::BasicArrayListS().jinit_BasicArrayListS_1(1);
                    list.add_1(surroundGeographicMapCellPosition);
                    pathsList.add_1(list);
                }
            }
            this.pathsHashtable.put_2(occupyGeographicMapCellPosition, pathsList);
        }
    }
    

    function getMoveOutOfBuildAreaPath_1(geographicMapCellPosition) {
        local pathsList = this.pathsHashtable.get_1(geographicMapCellPosition);
        return pathsList;
    }
    

    function getEndGeographicMapCellPositionList_0() {
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0();
    }
    

    function shouldHandleStartSameAsEnd_0() {
        return false;
    }
    

    function paint_1(graphics) {
        if (this.isVisible_0()) {
            ::AdvancedRTSGameLayer.paint_1.call(this, graphics);
            this.damageFloatersPaintableInterface.paint_1(graphics);
            this.healthBar.paint_1(graphics);
        }
    }
    

    function damage_2(damage, damageType) {
        ::AdvancedRTSGameLayer.damage_2.call(this, damage, damageType);
        this.damageFloaters.add_1(damage);
        if ((damage > 0)) {
            this.getHealthInterface_0().damage_1(damage);
        }
    }
    

    function getDamage_1(damageType) {
        return 0;
    }
    

    function addVisibility_0() {
        local geographicMapCellPositionArea = this.geographicMapCellPositionAreaBase;
        local occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0();
        ::VisibleCellPositionsSingleton.getInstance_0().addStationaryCellPositions_1(occupyList);
        local surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0();
        ::VisibleCellPositionsSingleton.getInstance_0().addStationaryCellPositions_1(surroundList);
    }
    

    function removeVisibility_0() {
        local occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0();
        ::VisibleCellPositionsSingleton.getInstance_0().removeStationaryCellPositions_1(occupyList);
        local surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0();
        ::VisibleCellPositionsSingleton.getInstance_0().removeStationaryCellPositions_1(surroundList);
    }
    

    function setDestroyed_1(destroyed) {
        ::AdvancedRTSGameLayer.setDestroyed_1.call(this, destroyed);
        if (this.isDestroyed_0()) {
            ::DropCellPositionHistory.getInstance_0().removeAll_1(this);
            ::TrackingEventHandler.getInstance_0().removeListener_1(this);
            if (this.local_) {
                this.removeVisibility_0();
            }
            if (!this.getHealthInterface_0().isAlive_0()) {
                local damage = this.getHealthInterface_0().getMaxHealth_0();
                if ((damage > 10)) {
                    ::SecondaryPlayerQueueFactory.getInstance_0().add_1(::ExplosionBasicSound.getInstance_0());
                    if ((damage < 100)) {
                        this.shakeListener.onSmallShakeEvent_0();
                        this.vibration.vibrate_3(this.duration, 0, 0);
                    } else if ((damage < 1000)) {
                        this.shakeListener.onMediumShakeEvent_0();
                        this.vibration.vibrate_3((this.duration * 2), 0, 0);
                    } else if ((damage < 3000)) {
                        this.shakeListener.onLargeShakeEvent_0();
                        this.vibration.vibrate_3((this.duration * 4), 0, 0);
                    }
                }
            }
        }
    }
    

    function createHudPaintable_0() {
        local buildingInfoHudPaintable = ::BuildingInfoHudPaintable.getInstance_0();
        buildingInfoHudPaintable.setBasicColorP_1(this.allBinaryGameLayerManagerP.getForegroundBasicColor_0());
        buildingInfoHudPaintable.setRtsLayer_1(this);
        return buildingInfoHudPaintable;
    }
    

    function getHudPaintable_0() {
        local buildingInfoHudPaintable = ::BuildingInfoHudPaintable.getInstance_0();
        return buildingInfoHudPaintable;
    }
    

    function getType_0() {
        return ::BuildingLayer.getStaticType_0();
    }
    

    function getStaticType_0() {
        return 2;
    }
    

    function getRotationAnimationInterface_0() {
        return ::AdvancedRTSGameLayer.getRotationAnimationInterface_0.call(this);
    }
    

    function setFrame_1(index) {
        ::AdvancedRTSGameLayer.setFrame_1.call(this, index);
    }
}



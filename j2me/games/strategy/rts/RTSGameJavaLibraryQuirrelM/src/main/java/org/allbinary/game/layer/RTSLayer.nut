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
// package org.allbinary.game.layer

::RTSLayer <- class(::MultiPlayerGameLayer) {
    static jclassname = "RTSLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " TickableInterface GameInputInterface GameKeyEventSourceInterface RTSInterface PathFindingLayerInterface ";
    debug = false;
    showMoreCaptionStates = false;
    inputProcessorArray = null;
    rtsLayer2LogHelper = null;
    waypointLogHelperP = null;
    waypoint2LogHelperP = null;
    waypointRunnableLogHelperP = null;
    rtsFormInput = null;
    verticleBuildAnimationInterface = null;
    rangeAnimation = null;
    initRangeAnimation = null;
    sensorRangeAnimation = null;
    initSensorRangeAnimation = null;
    baseAnimationInterface = null;
    buildFrameTimeHelper = null;
    buildAnimationInterface = null;
    animationInterface = null;
    initAnimationInterface = null;
    indexedButShouldBeRotationAnimationInterface = null;
    emptyAnimationInterface = null;
    destroyAnimationInterface = null;
    fireTimeHelper = null;
    rootName = null;
    hashtable = null;
    BUILD_VALUE = 0;
    geographicMapCellPositionAreaBase = null;
    healthInterface = null;
    level = 0;
    maxLevel = 0;
    hackVerticleBuild = 0;
    slightAngle = 0;
    percentCompleteP = 0;
    destroyed = false;
    selected = false;
    rtsLayerUtil = null;
    layerDistanceUtil = null;

    function initFields_RTSLayer() {
        this.debug = true;
        this.showMoreCaptionStates = this.debug;
        this.inputProcessorArray = ::jnewarray(::InputFactory.getInstance_0().MAX, null);
        this.rtsLayer2LogHelper = ::RTSLayer2LogHelper.getInstance_0();
        this.waypointLogHelperP = ::WaypointLogHelper.getInstance_0();
        this.waypoint2LogHelperP = ::Waypoint2LogHelper.getInstance_0();
        this.waypointRunnableLogHelperP = ::WaypointRunnableLogHelper.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.buildFrameTimeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(50);
        ;
        ;
        ;
        ;
        ;
        ;
        this.fireTimeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(700);
        ;
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        this.BUILD_VALUE = 63;
        ;
        this.healthInterface = ::Health.staticGet_NULL_HEALTH();
        this.level = 1;
        this.maxLevel = 1;
        this.hackVerticleBuild = this.BUILD_VALUE;
        this.slightAngle = 0;
        ;
        this.destroyed = false;
        this.selected = false;
        this.rtsLayerUtil = ::RTSLayerUtil.getInstance_0();
        this.layerDistanceUtil = ::LayerDistanceUtil.getInstance_0();
    }
    function staticGet_id() {
        if (!("RTSLayer.id" in ::jstatic)) {
            ::jstatic["RTSLayer.id"] <- 0;
            ::jstatic["RTSLayer.id"] <- 0;
        }
        return ::jstatic["RTSLayer.id"];
    }
    function staticSet_id(value) {
        ::jstatic["RTSLayer.id"] <- value;
        return value;
    };
    function staticGet_MAIN_INDEX() {
        if (!("RTSLayer.MAIN_INDEX" in ::jstatic)) {
            ::jstatic["RTSLayer.MAIN_INDEX"] <- 0;
            ::jstatic["RTSLayer.MAIN_INDEX"] <- 0;
        }
        return ::jstatic["RTSLayer.MAIN_INDEX"];
    }
    function staticSet_MAIN_INDEX(value) {
        ::jstatic["RTSLayer.MAIN_INDEX"] <- value;
        return value;
    };
    function staticGet_SECONDARY_INDEX() {
        if (!("RTSLayer.SECONDARY_INDEX" in ::jstatic)) {
            ::jstatic["RTSLayer.SECONDARY_INDEX"] <- 0;
            ::jstatic["RTSLayer.SECONDARY_INDEX"] <- 1;
        }
        return ::jstatic["RTSLayer.SECONDARY_INDEX"];
    }
    function staticSet_SECONDARY_INDEX(value) {
        ::jstatic["RTSLayer.SECONDARY_INDEX"] <- value;
        return value;
    };
    

    function createSimulatedInstance_1(remoteInfo) {
        local nullAnimationInterfaceFactoryInterface = ::NullAnimationFactory.getFactoryInstance_0();
        local nullIndexedAnimationInterfaceFactoryInterface = ::NullIndexedAnimationFactory.getFactoryInstance_0();
        return ::RTSLayer().jinit_RTSLayer_16(::RemoteInfo.staticGet_REMOTE_INFO(), ::GroupFactory.getInstance_0().NULL_GROUP_ARRAY, ::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING, ::Health.staticGet_NULL_HEALTH(), ::NullRTSFormInputFactory.getInstance_0(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, ::NullIndexedAnimationFactory.getFactoryInstance_0(), ::RectangleFactory.staticGet_SINGLETON(), 0, 0, ::TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition_0());
    }
    

    function jinit_RTSLayer_16(remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition) {
        ::MultiPlayerGameLayer.jinit_MultiPlayerGameLayer_5.call(this, remoteInfo, groupInterface, name, rectangle, viewPosition);
        this.initFields_RTSLayer();
        this.initInputProcessors_0();
        this.rootName = rootName;
        this.healthInterface = healthInterface;
        this.rtsFormInput = rtsFormInput;
        this.setPosition_3(x, y, this.z);
        this.verticleBuildAnimationInterface = verticleBuildAnimationInterfaceFactoryInterface.getInstance_1(0);
        this.buildAnimationInterface = buildAnimationInterfaceFactoryInterface.getInstance_1(0);
        this.baseAnimationInterface = baseAnimationInterfaceFactoryInterface.getInstance_1(0);
        this.emptyAnimationInterface = emptyAnimationInterfaceFactoryInterface.getInstance_1(0);
        this.indexedButShouldBeRotationAnimationInterface = animationInterfaceFactoryInterface.getInstance_1(0);
        this.initAnimationInterface = this.indexedButShouldBeRotationAnimationInterface;
        this.destroyAnimationInterface = proceduralAnimationInterfaceFactoryInterface.getInstanceAnimation_1(this.indexedButShouldBeRotationAnimationInterface);
        local animation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        this.rangeAnimation = animation;
        this.initRangeAnimation = animation;
        this.sensorRangeAnimation = animation;
        this.initSensorRangeAnimation = animation;
        this.animationInterface = this.initAnimationInterface;
        this.geographicMapCellPositionAreaBase = ::GeographicMapCellPositionArea().jinit_GeographicMapCellPositionArea_1(this);
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        ::MultiPlayerGameLayer.setAllBinaryGameLayerManager_1.call(this, allBinaryGameLayerManager);
        local geographicMapCompositeInterface = this.allBinaryGameLayerManagerP;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        local tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        local viewPosition2 = this.getViewPosition_0();
        viewPosition2.setTiledLayer_1(tiledLayer);
        this.updateWaypointBehavior_1(geographicMapInterface);
    }
    

    function updateWaypointBehavior_1(geographicMapInterface) {
        this.geographicMapCellPositionAreaBase.update_1(geographicMapInterface);
    }
    

    function construct_1(rtsPlayerLayerInterface) {
        ::ViewPositionEventHandler.getInstance_0().addListener_1(this);
        this.animationInterface = this.buildAnimationInterface;
        this.hackVerticleBuild = 0;
    }
    

    function select_0() {
        this.rangeAnimation = this.initRangeAnimation;
        this.sensorRangeAnimation = this.initSensorRangeAnimation;
        this.setSelected_1(true);
    }
    

    function deselect_0() {
        local animation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        this.rangeAnimation = animation;
        this.sensorRangeAnimation = animation;
        this.setSelected_1(false);
    }
    

    function setSelected_1(selected) {
        this.selected = selected;
    }
    

    function isSelected_0() {
        return this.selected;
    }
    

    function getPercentComplete_0() {
        return this.percentCompleteP;
    }
    

    function getScrollSelectionForm_0() {
        return ::ScrollSelectionForm.getNullScrollSelectionForm_0();
    }
    

    function initInputProcessors_0() {
        ::GameInputProcessorUtil.init_1(this.inputProcessorArray);
    }
    

    function processBuiltTick_1(allBinaryLayerManager) {
        this.animationInterface = this.indexedButShouldBeRotationAnimationInterface;
    }
    

    function processTick_1(allBinaryLayerManager) {
        try {
            if (this.isCompleted_0()) {
                this.processBuiltTick_1(allBinaryLayerManager);
            } else {
                this.build_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "processTick", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function processInput_1(layerManager) {
    }
    

    function reload_0() {
    }
    

    function onMovement_1(trackingEvent) {
    }
    

    function onMovementFound_1(trackingEvent) {
    }
    

    function paint_1(graphics) {
        ::MultiPlayerGameLayer.paintFirst_1.call(this, graphics);
        local viewPosition = this.getViewPosition_0();
        local viewX = viewPosition.getX_0();
        local viewY = viewPosition.getY_0();
        this.getAnimationInterface_0().paintXY_3(graphics, viewX, viewY);
    }
    

    function damage_2(damage, damageType) {
    }
    

    function getSourceId_0() {
        return ::RTSLayer.staticGet_id();
    }
    

    function downgrade_0() {
        this.rtsLayerUtil.downgrade_1(this);
    }
    

    function upgrade_0() {
        this.rtsLayerUtil.upgrade_1(this);
    }
    

    function isCompleted_0() {
        if ((this.hackVerticleBuild < this.BUILD_VALUE)) {
            return false;
        } else {
            return true;
        }
    }
    

    function build_0() {
        if (this.buildFrameTimeHelper.isTimeTNT_0()) {
            this.animationInterface = this.buildAnimationInterface;
            this.verticleBuildAnimationInterface.nextFrame_0();
            this.hackVerticleBuild += (this.hackVerticleBuild != 2147483647 ? 1 : -4294967295);
        }
        this.percentCompleteP = ::jint(::jint(100 * this.hackVerticleBuild) / this.BUILD_VALUE);
        this.getHudPaintable_0().updateInfo_0();
    }
    

    function isSelfUpgradeable_0() {
        return true;
    }
    

    function getCost_0() {
        return this.rtsLayerUtil.getCost_1(this);
    }
    

    function getDowngradeCost_0() {
        return this.rtsLayerUtil.getDowngradeCost_1(this);
    }
    

    function getUpgradeCost_0() {
        return this.rtsLayerUtil.getUpgradeCost_1(this);
    }
    

    function isUpgradeable_0() {
        if ((this.getLevel_0() < this.getMaxLevel_0())) {
            return true;
        } else {
            return false;
        }
    }
    

    function isDowngradeable_0() {
        if ((this.getLevel_0() > 1)) {
            return true;
        } else {
            return false;
        }
    }
    

    function getLevel_0() {
        return this.level;
    }
    

    function setLevel_1(level) {
        this.level = level;
    }
    

    function getVerticleBuildAnimationInterface_0() {
        return this.verticleBuildAnimationInterface;
    }
    

    function getAnimationInterface_0() {
        return this.animationInterface;
    }
    

    function setAnimationInterface_1(animationInterface) {
        this.animationInterface = animationInterface;
    }
    

    function setTarget_1(targetGameLayer) {
        local anotherTargetDistance = this.layerDistanceUtil.getDistance_2(this, targetGameLayer);
        local waypointBehaviorBase = this.getWaypointBehavior_0();
        waypointBehaviorBase.setTargetWithDistance_2(targetGameLayer, anotherTargetDistance);
    }
    

    function createHudPaintable_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getHudPaintable_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getMaxLevel_0() {
        return this.maxLevel;
    }
    

    function setMaxLevel_1(maxLevel) {
        this.maxLevel = maxLevel;
    }
    

    function getHealthInterface_0() {
        return this.healthInterface;
    }
    

    function setHealthInterface_1(healthInterface) {
        this.healthInterface = healthInterface;
    }
    

    function getRTSFormInput_0() {
        return this.rtsFormInput;
    }
    

    function isDestroyed_0() {
        return this.destroyed;
    }
    

    function setDestroyed_1(destroyed) {
        this.destroyed = destroyed;
        if (this.isDestroyed_0()) {
            ::DestroyedLayerProcessor.getInstance_0().add_1(this);
            ::ViewPositionEventHandler.getInstance_0().removeListener_1(this);
        }
    }
    

    function getEndGeographicMapCellPositionList_0() {
        return this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0();
    }
    

    function getGeographicMapCellPositionArea_0() {
        return this.geographicMapCellPositionAreaBase;
    }
    

    function shouldHandleStartSameAsEnd_0() {
        return true;
    }
    

    function handleCost_1(ownerLayer) {
    }
    

    function getWaypointBehavior_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getParentLayer_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getRTSLayer2LogHelper_0() {
        return this.rtsLayer2LogHelper;
    }
    

    function getWaypointLogHelper_0() {
        return this.waypointLogHelperP;
    }
    

    function getWaypoint2LogHelper_0() {
        return this.waypoint2LogHelperP;
    }
    

    function getWaypointRunnableLogHelper_0() {
        return this.waypointRunnableLogHelperP;
    }
    

    function shouldAddWaypointFromBuilding_0() {
        return false;
    }
    

    function getCaptionAnimationHelper_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isShowMoreCaptionStates_0() {
        return this.showMoreCaptionStates;
    }
    

    function init_2(geographicMapCellHistory, geographicMapCellPositionBasicArrayList) {
    }
    

    function getCurrentGeographicMapCellPosition_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getTopLeftGeographicMapCellPosition_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getMoveOutOfBuildAreaPath_1(geographicMapCellPosition) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setClosestGeographicMapCellHistory_1(pathsList) {
    }
    

    function teleportTo_1(geographicMapCellPosition) {
    }
    

    function setLoad_1(resource) {
    }
    

    function getSurroundingGeographicMapCellPositionList_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function trackTo_1(reason) {
    }
    

    function trackToDXY_2(dx, dy) {
    }
    

    function isWaypointListEmptyOrOnlyTargets_0() {
        return false;
    }
    

    function getTrackingEvent_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function buildingChase_2(allbinaryLayer, cellPosition) {
        return false;
    }
    

    function allStop_0() {
    }
    

    function getMinStaticType_0() {
        return 1;
    }
    

    function getMaxStaticType_0() {
        return 4;
    }
    

    function isRTSLayer_1(layerInterface) {
        if (((layerInterface.getType_0() >= ::RTSLayer.getMinStaticType_0()) && (layerInterface.getType_0() <= ::RTSLayer.getMaxStaticType_0()))) {
            return true;
        }
        return false;
    }
    

    function implmentsTickableInterface_0() {
        return true;
    }
    

    function implmentsGameInputInterface_0() {
        return true;
    }
    

    function getRootName_0() {
        return this.rootName;
    }
    

    function getRotationAnimationInterface_0() {
        return this.indexedButShouldBeRotationAnimationInterface;
    }
    

    function setFrame_1(index) {
        this.getRotationAnimationInterface_0().setFrame_1(index);
    }
    

    function setRotationAnimationInterface_1(rotationAnimationInterface) {
        this.indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface;
    }
}



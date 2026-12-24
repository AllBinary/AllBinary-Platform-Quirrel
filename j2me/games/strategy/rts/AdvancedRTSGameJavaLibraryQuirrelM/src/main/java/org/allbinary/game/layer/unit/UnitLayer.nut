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
// package org.allbinary.game.layer.unit

::UnitLayer <- class(::AdvancedRTSGameLayer) {
    static jclassname = "UnitLayer";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " BuildingEventListenerInterface TrackingEventListenerInterface ";
    static jclinitstate = [0, "UnitLayer"];
    basicColorFactory = null;
    groupCommonFactory = null;
    layerPartialCellPositionsUtil = null;
    layerDistanceUtil = null;
    angleFactory = null;
    cellPositionFactory = null;
    maxResourceLoad = 0;
    vehicleProperties = null;
    accelerationBasicDecimal = null;
    decelerationBasicDecimal = null;
    trackingEvent = null;
    damageFloaters = null;
    damageFloatersPaintableInterface = null;
    healthBar = null;
    moveSoundInterface = null;
    initResourceAnimation = null;
    resourceAnimation = null;
    initPathAnimation = null;
    pathAnimation = null;
    captionAnimationHelper = null;
    decalAnimation = null;
    waypointLayerInterfaceFactoryInterface = null;
    resourceLoad = 0;
    weaponRange = 0;
    rtsLogHelper = null;
    rotationAnimationInterfaceP = null;
    movementAngle = null;
    steeringInsideGeographicMapCellPosition = null;
    sensorGeographicMapCellPositionList = null;
    CAPITAL_EVENT = null;

    function initFields_UnitLayer() {
        this.basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.groupCommonFactory = ::GroupCommonFactory.getInstance_0();
        this.layerPartialCellPositionsUtil = ::LayerPartialCellPositionsUtil.getInstance_0();
        this.layerDistanceUtil = ::LayerDistanceUtil.getInstance_0();
        this.angleFactory = ::AngleFactory.getInstance_0();
        this.cellPositionFactory = ::CellPositionFactory.getInstance_0();
        ;
        ;
        this.accelerationBasicDecimal = ::BasicDecimal().jinit_BasicDecimal_1(1600);
        this.decelerationBasicDecimal = ::BasicDecimal().jinit_BasicDecimal_1(::jint(-1000));
        ;
        ;
        ;
        ;
        ;
        ;
        this.resourceAnimation = ::NullIndexedAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        ;
        this.pathAnimation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        this.captionAnimationHelper = ::CaptionAnimationHelper().jinit_CaptionAnimationHelper_5(::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(::LayerCaptionResources.getInstance_0().RESOURCE).getInstance_1(0), ::jint(-23), ::jint(-25), 6, 0);
        ;
        ;
        this.resourceLoad = 0;
        ;
        this.rtsLogHelper = ::RTSLayerLogHelper.getInstance_0();
        ;
        this.movementAngle = this.angleFactory.NOT_ANGLE;
        this.steeringInsideGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        this.sensorGeographicMapCellPositionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.CAPITAL_EVENT = ::CapitalEvent().jinit_CapitalEvent_1(this);
    }
    function staticGet_partialPositionList() {
        if (::UnitLayer.jclinitstate[0] != 3) {
            ::jclinit(::UnitLayer);
            if (!("UnitLayer.partialPositionList" in ::jstatic)) {
                ::jstatic["UnitLayer.partialPositionList"] <- null;
                ::jstatic["UnitLayer.partialPositionList"] <- ::BasicArrayListS().jinit_BasicArrayListS_1(4);
            }
        }
        return ::jstatic["UnitLayer.partialPositionList"];
    }
    function staticSet_partialPositionList(value) {
        if (::UnitLayer.jclinitstate[0] != 3) ::jclinit(::UnitLayer);
        ::jstatic["UnitLayer.partialPositionList"] <- value;
        return value;
    };
    function staticGet_SENSOR_RANGE_MULTIPLIER() {
        if (!("UnitLayer.SENSOR_RANGE_MULTIPLIER" in ::jstatic)) ::jstatic["UnitLayer.SENSOR_RANGE_MULTIPLIER"] <- 6;
        return ::jstatic["UnitLayer.SENSOR_RANGE_MULTIPLIER"];
    }
    function staticSet_SENSOR_RANGE_MULTIPLIER(value) {
        if (::UnitLayer.jclinitstate[0] != 3) ::jclinit(::UnitLayer);
        ::jstatic["UnitLayer.SENSOR_RANGE_MULTIPLIER"] <- value;
        return value;
    };
    function staticGet_MOVE() {
        if (!("UnitLayer.MOVE" in ::jstatic)) ::jstatic["UnitLayer.MOVE"] <- "Moving";
        return ::jstatic["UnitLayer.MOVE"];
    }
    function staticSet_MOVE(value) {
        if (::UnitLayer.jclinitstate[0] != 3) ::jclinit(::UnitLayer);
        ::jstatic["UnitLayer.MOVE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UnitLayer, ["partialPositionList", "SENSOR_RANGE_MULTIPLIER", "MOVE"]);
    }
    

    function jinit_UnitLayer_25(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, vehicleProperties, healthInterface, maxResourceLoad, moveSoundInterface, waypointLayerInterfaceFactoryInterface, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, direction, x, y, z, viewPosition) {
        if (::UnitLayer.jclinitstate[0] != 3) ::jclinit(::UnitLayer);
        ::AdvancedRTSGameLayer.jinit_AdvancedRTSGameLayer_18.call(this, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, ::WaypointRTSFormInput().jinit_WaypointRTSFormInput_2(groupInterface, true), animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition);
        this.initFields_UnitLayer();
        this.setCollidableInferface_1(::CollidableUnitBehavior().jinit_CollidableUnitBehavior_1(true));
        this.waypointLayerInterfaceFactoryInterface = waypointLayerInterfaceFactoryInterface;
        this.maxResourceLoad = ::jcall(maxResourceLoad, "shortValue_0");
        this.moveSoundInterface = moveSoundInterface;
        if (::Features.getInstance_0().isFeature_1(::GameFeatureFactory.getInstance_0().DAMAGE_FLOATERS)) {
            this.damageFloaters = ::PtsDamageFloaters().jinit_PtsDamageFloaters_1(this);
            this.damageFloatersPaintableInterface = this.damageFloaters;
        } else {
            this.damageFloatersPaintableInterface = ::NullPaintable.getInstance_0();
            this.damageFloaters = ::DamageFloaters().jinit_DamageFloaters_0();
        }
        if (::Features.getInstance_0().isFeature_1(::GameFeatureFactory.getInstance_0().HEALTH_BARS)) {
            this.healthBar = ::HealthBar().jinit_HealthBar_4(this, this.getHealthInterface_0(), ::HealthBarTwodAnimation().jinit_HealthBarTwodAnimation_2(this, ::BasicHudFactory.getInstance_0().BOTTOMLEFT), ::jint(-1));
        } else {
            this.healthBar = ::NullPaintable.getInstance_0();
        }
        this.decalAnimation = decalAnimationInterfaceFactoryInterface.getInstance_1(0);
        this.initResourceAnimation = resourceAnimationInterfaceFactoryInterface.getInstance_1(0);
        this.initResourceAnimation.setFrameByDirection_1(direction);
        this.decalAnimation.setFrameByDirection_1(direction);
        this.rotationAnimationInterfaceP = this.indexedButShouldBeRotationAnimationInterface;
        this.rotationAnimationInterfaceP.setFrameByDirection_1(direction);
        this.setMaxLevel_1(12);
        this.vehicleProperties = vehicleProperties;
        this.trackingEvent = ::TrackingEvent().jinit_TrackingEvent_1(this);
        this.initPathAnimation = ::PathAnimation().jinit_PathAnimation_2(this, ::LinePathRelativeAnimation.getInstance_0());
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        ::AdvancedRTSGameLayer.setAllBinaryGameLayerManager_1.call(this, allBinaryGameLayerManager);
        this.initPathAnimation.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
    }
    

    function updateWaypointBehavior_1(geographicMapInterface) {
        local hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        hashtable.put_2(this.groupCommonFactory.ID, this.getGroupInterface_0());
        hashtable.put_2(::Layer.staticGet_ID(), this);
        hashtable.put_2(::AllBinaryGameLayerManager.staticGet_ID(), this.allBinaryGameLayerManagerP);
        this.setWaypointBehavior_1(::UnitWaypointBehavior2().jinit_UnitWaypointBehavior2_2(this, this.waypointLayerInterfaceFactoryInterface.getNextInstance_4(hashtable, this.x, this.y, this.z)));
        local features = ::Features.getInstance_0();
        local waypoint = (::J2MEUtil.isHTML_0() ? ::MultipassNoCacheWaypoint().jinit_MultipassNoCacheWaypoint_2(this, ::AttackSound.getInstance_0()) : ::NoCacheWaypoint().jinit_NoCacheWaypoint_2(this, ::AttackSound.getInstance_0()));
        this.getWaypointBehavior_0().setWaypoint_1(waypoint);
        ::AdvancedRTSGameLayer.updateWaypointBehavior_1.call(this, geographicMapInterface);
        this.initRangeHack_0();
    }
    

    function construct_1(rtsPlayerLayerInterface) {
        ::AdvancedRTSGameLayer.construct_1.call(this, rtsPlayerLayerInterface);
        ::TrackingEventHandler.getInstance_0().addListenerInterface_1(this);
        ::WaypointEventHandlerFactory.getInstance_1(this.getGroupInterface_0()[0]).addListenerInterface_1(this.getUnitWaypointBehavior_0());
        ::BuildingEventHandler.getInstance_0().addListenerInterface_1(this);
        this.getUnitWaypointBehavior_0().setCurrentPathGeographicMapCellPosition_1(this.getCurrentGeographicMapCellPosition_0());
        this.updateSensorGeographicMapCellPositionList_0();
        this.getUnitWaypointBehavior_0().setLastPathGeographicMapCellPosition_1(this.getUnitWaypointBehavior_0().getCurrentPathGeographicMapCellPosition_0());
    }
    

    function updateSensorGeographicMapCellPositionList_0() {
        if (::VisibleCellPositionsSingleton.getInstance_0().shouldProcess_0()) {
            local currentGeographicMapCellPosition = this.getCurrentGeographicMapCellPosition_0();
            this.sensorGeographicMapCellPositionList.clear_0();
            this.sensorGeographicMapCellPositionList.add_1(currentGeographicMapCellPosition);
            local sensorRange = ::jint(this.weaponRange * ::UnitLayer.staticGet_SENSOR_RANGE_MULTIPLIER());
            local geographicMapCompositeInterface = this.allBinaryGameLayerManagerP;
            local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
            local tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
            local totalCells = ((::jint(sensorRange / tiledLayer.getCellHeight_0())) / 2);
            local geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0();
            local column = currentGeographicMapCellPosition.getColumn_0();
            local row = currentGeographicMapCellPosition.getRow_0();
            local lastColumn = ::jint(column + totalCells);
            local lastRow = ::jint(row + totalCells);
            if ((lastColumn > tiledLayer.getColumns_0())) {
                lastColumn = tiledLayer.getColumns_0();
            }
            if ((lastRow > tiledLayer.getRows_0())) {
                lastRow = tiledLayer.getRows_0();
            }
            local firstColumn = ::jint(column - totalCells);
            local firstRow = ::jint(row - totalCells);
            if ((firstColumn < 0)) {
                firstColumn = 0;
            }
            if ((firstRow < 0)) {
                firstRow = 0;
            }
            for (local index = ::jint(lastColumn - 1); (index >= firstColumn); index--) {
                for (local index2 = ::jint(lastRow - 1); (index2 >= firstRow); index2--) {
                    local geographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(index, index2);
                    if (!::jcall(this.sensorGeographicMapCellPositionList, "contains_1", geographicMapCellPosition)) {
                        this.sensorGeographicMapCellPositionList.add_1(geographicMapCellPosition);
                    }
                }
            }
        }
    }
    

    function getSensorGeographicMapCellPositionList_0() {
        return this.sensorGeographicMapCellPositionList;
    }
    

    function select_0() {
        this.pathAnimation = this.initPathAnimation;
        ::AdvancedRTSGameLayer.select_0.call(this);
    }
    

    function deselect_0() {
        this.pathAnimation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        ::AdvancedRTSGameLayer.deselect_0.call(this);
    }
    

    function setSelected_1(selected) {
        ::AdvancedRTSGameLayer.setSelected_1.call(this, selected);
        if (selected) {
            if (this.debug) {
                this.rtsLogHelper = ::RTSLayerSelectedLogHelper.getInstance_0();
            }
            this.rtsLayer2LogHelper = ::RTSLayer2SelectedLogHelper.getInstance_0();
        } else {
            if (this.debug) {
                this.rtsLogHelper = ::RTSLayerLogHelper.getInstance_0();
            }
            this.rtsLayer2LogHelper = ::RTSLayer2LogHelper.getInstance_0();
        }
    }
    

    function setClosestGeographicMapCellHistory_1(pathsList) {
        this.rtsLogHelper.setClosestGeographicMapCellHistory_2(this, pathsList);
        local closestIndex = ::jint(-1);
        local shortestDistance = ::Integer.staticGet_MAX_VALUE();
        local currentDistance = ::Integer.staticGet_MAX_VALUE();
        for (local index = ::jint(pathsList.size_0() - 1); (index >= 0); index--) {
            local geographicMapCellPositionBasicArrayList = pathsList.get_1(index);
            local geographicMapCellPosition = geographicMapCellPositionBasicArrayList.get_1(::jint(geographicMapCellPositionBasicArrayList.size_0() - 1));
            currentDistance = this.layerDistanceUtil.getDistanceAt_2(this, geographicMapCellPosition.getMidPoint_0());
            if ((currentDistance < shortestDistance)) {
                shortestDistance = currentDistance;
                closestIndex = index;
            }
        }
        if ((closestIndex >= 0)) {
            local geographicMapCellPositionBasicArrayList = pathsList.get_1(closestIndex);
            local geographicMapCellPosition = geographicMapCellPositionBasicArrayList.get_1(0);
            this.teleportTo_1(geographicMapCellPosition);
        }
    }
    

    function init_2(geographicMapCellHistory, geographicMapCellPositionBasicArrayList) {
        geographicMapCellHistory.trackAll_1(geographicMapCellPositionBasicArrayList);
    }
    

    function onMovement_1(trackingEvent) {
        try {
            local layerInterface = trackingEvent.getLayerInterface_0();
            if ((layerInterface.getGroupInterface_0()[0] != this.getGroupInterface_0()[0])) {
                this.getUnitWaypointBehavior_0().getPossibleTargetList_0().add_1(layerInterface);
                layerInterface.onMovementFound_1(this.getTrackingEvent_0());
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
    

    function onMovementFound_1(trackingEvent) {
        local layerInterface = trackingEvent.getLayerInterface_0();
        if ((layerInterface.getGroupInterface_0()[0] != this.getGroupInterface_0()[0])) {
            this.getUnitWaypointBehavior_0().getPossibleTargetList_0().add_1(layerInterface);
        }
    }
    

    function initRangeHack_0() {
        local basicWeaponPart = this.getPartInterfaceArray_0()[0];
        local weaponProperties = basicWeaponPart.getWeaponProperties_0();
        this.weaponRange = weaponProperties.getRange_0();
        this.initRangeAnimation = ::AdjustedCircleAnimation.createW_4(this.weaponRange, this.weaponRange, this.getWidth_0(), this.basicColorFactory.GREEN);
        local sensorRange = ::jint(this.weaponRange * ::UnitLayer.staticGet_SENSOR_RANGE_MULTIPLIER());
        this.initSensorRangeAnimation = ::AdjustedCircleAnimation.createW_4(sensorRange, sensorRange, this.getWidth_0(), this.basicColorFactory.RED);
        this.getUnitWaypointBehavior_0().initRange_1(this.weaponRange);
        { let jso1 = this.fireTimeHelper; jso1.delay = (::jint(weaponProperties.getReloadTime_0())) };
    }
    

    function processBuiltTick_1(allBinaryLayerManager) {
        if (!this.getHealthInterface_0().isAlive_0()) {
            if (this.isReadyForExplosion_0()) {
                local currentFrame = this.destroyAnimationInterface.getFrame_0();
                local size = (this.destroyAnimationInterface.getSize_0() - 1);
                if ((currentFrame == size)) {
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
                this.setReadyForExplosion_1(true);
            }
        } else {
            ::AdvancedRTSGameLayer.processBuiltTick_1.call(this, allBinaryLayerManager);
        }
        this.captionAnimationHelper.tick_0();
        this.getUnitWaypointBehavior_0().processTick_1(allBinaryLayerManager);
    }
    

    function teleportTo_1(geographicMapCellPosition) {
        local point = geographicMapCellPosition.getMidPoint_0();
        this.setPosition_3(::jint(point.getX_0() - this.getHalfWidth_0()), ::jint(point.getY_0() - this.getHalfHeight_0()), this.z);
    }
    

    function getCurrentGeographicMapCellPosition_0() {
        local geographicMapCompositeInterface = this.allBinaryGameLayerManagerP;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        local geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY_2((this.x + this.getHalfWidth_0()), (this.y + this.getHalfHeight_0()));
        local raceTrackGeographicMap = geographicMapInterface;
        if (!raceTrackGeographicMap.isValid_1(geographicMapCellPosition)) {
            throw ::Exception().jinit_Exception_1(("Position is not really on the map: " + ::jstr(geographicMapCellPosition)));
        }
        return geographicMapCellPosition;
    }
    

    function fire_2(layerManager, gameKeyEvent) {
        if (this.fireTimeHelper.isTimeTNT_0()) {
            this.fireAll_1(layerManager);
        } else {
            this.reload_0();
        }
    }
    

    function left_0() {
        this.initResourceAnimation.previousRotation_0();
        this.decalAnimation.previousRotation_0();
        this.rotationAnimationInterfaceP.previousRotation_0();
    }
    

    function right_0() {
        this.initResourceAnimation.nextRotation_0();
        this.decalAnimation.nextRotation_0();
        this.rotationAnimationInterfaceP.nextRotation_0();
    }
    

    function down_0() {
        local velocityProperties = this.getVehicleProperties_0().getVelocityProperties_0();
        if (!velocityProperties.isOverXYMaxForwardVelocity_0()) {
            this.accelerate_1(this.decelerationBasicDecimal);
        }
    }
    

    function up_0() {
        local velocityProperties = this.getVehicleProperties_0().getVelocityProperties_0();
        if (!velocityProperties.isOverXYMaxForwardVelocity_0()) {
            this.accelerate_1(this.accelerationBasicDecimal);
        }
    }
    

    function initInputProcessors_0() {
        { let jix1 = ::Canvas.staticGet_RIGHT(); this.inputProcessorArray[jix1] = ::SpecialRightGameInputProcessor().jinit_SpecialRightGameInputProcessor_1(this) };
        { let jix1 = ::Canvas.staticGet_LEFT(); this.inputProcessorArray[jix1] = ::SpecialLeftGameInputProcessor().jinit_SpecialLeftGameInputProcessor_1(this) };
        { let jix1 = ::Canvas.staticGet_KEY_NUM0(); this.inputProcessorArray[jix1] = ::SpecialFireGameInputProcessor().jinit_SpecialFireGameInputProcessor_1(this) };
        { let jix1 = ::Canvas.staticGet_KEY_POUND(); this.inputProcessorArray[jix1] = this.inputProcessorArray[::Canvas.staticGet_KEY_NUM0()] };
        { let jix1 = ::Canvas.staticGet_DOWN(); this.inputProcessorArray[jix1] = ::SpecialDownGameInputProcessor().jinit_SpecialDownGameInputProcessor_1(this) };
        { let jix1 = ::Canvas.staticGet_UP(); this.inputProcessorArray[jix1] = ::SpecialUpGameInputProcessor().jinit_SpecialUpGameInputProcessor_1(this) };
        ::AdvancedRTSGameLayer.initInputProcessors_0.call(this);
    }
    

    function processInput_1(layerManager) {
        local list = this.getGameKeyEventList_0();
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            local anyType = list.get_1(index);
            local key = ::GameKeyEventUtil.getKey_1(anyType);
            this.inputProcessorArray[key].processEvent_2(layerManager, ::GameKeyEvent.staticGet_NONE());
        }
        list.clear_0();
        this.groundFriction_0();
        this.move_0();
    }
    

    function accelerate_1(accelerate) {
        this.getVehicleProperties_0().getVelocityProperties_0().addVelocityi_3(accelerate.getUnscaled_0(), ::jint(this.rotationAnimationInterfaceP.getAngleInfoP_0().getAngle_0()), 90);
    }
    

    function fireAll_1(layerManager) {
        local angleInfo = this.rotationAnimationInterfaceP.getAngleInfoP_0();
        local angle = ::jint(((angleInfo.getAngle_0() + this.slightAngle)));
        this.hashtable.put_2(::SmallIntegerSingletonFactory.getInstance_0().getAt_1(1), ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(::jint(::AngleFactory.getInstance_0().getAt_1(angle).getValue_0())));
        local salvoInterface = this.getPartInterfaceArray_0()[0];
        salvoInterface.process_3(layerManager, ::jshort(angle), ::jshort(90));
    }
    

    function downgrade_0() {
        if ((this.getLevel_0() > 1)) {
            ::AdvancedRTSGameLayer.downgrade_0.call(this);
        }
    }
    

    function upgrade_0() {
        ::AdvancedRTSGameLayer.upgrade_0.call(this);
        this.initRangeHack_0();
    }
    

    function groundFriction_0() {
        local vehicleFrictionProperties = this.getVehicleProperties_0().getVehicleFrictionProperties_0();
        this.getVehicleProperties_0().getVehicleFrictionProperties_0().friction_2(this.getVehicleProperties_0().getVelocityProperties_0(), vehicleFrictionProperties.getTireFrictionNominator_0());
    }
    

    function trackTo_1(reason) {
        local waypointBehaviorBase = this.waypointBehaviorBase;
        local nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0();
        local point = nextUnvisitedPathGeographicMapCellPosition.getMidPoint_0();
        local dx = ::jint((::jint(this.getXP_0() + this.getHalfWidth_0())) - point.getX_0());
        local dy = ::jint((::jint(this.getYP_0() + this.getHalfHeight_0())) - point.getY_0());
        this.rtsLogHelper.trackTo_5(this, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason);
        this.trackToDXY_2(dx, dy);
    }
    

    function trackToDXY_2(dx, dy) {
        local angleOfTarget = 0;
        this.trackToDXYTargetAngle_3(dx, dy, angleOfTarget);
    }
    

    function turnTo_3(dx, dy, targetAngle) {
        local waypointBehaviorBase = this.waypointBehaviorBase;
        local nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0();
        local evading = false;
        if ((this.getUnitWaypointBehavior_0().getSensorAction_0() == ::SensorActionFactory.getInstance_0().EVADE)) {
            this.rtsLogHelper.evade_1(this);
            evading = true;
            targetAngle += (targetAngle <= 2147483467 ? 180 : 180 - 4294967296);
        }
        local angleInfo = this.rotationAnimationInterfaceP.getAngleInfoP_0();
        local angle = ::FrameUtil.getInstance_0().adjustAngleToFrameAngle_1(::jint(::jint(angleInfo.getAngle_0()) - 270));
        this.rtsLogHelper.turnTo_8(this, dx, dy, angleInfo, angle, this.movementAngle, evading, targetAngle);
        local gameKeyEventFactory = ::GameKeyEventFactory.getInstance_0();
        if (((dx == 0) && (dy == 0))) {
            this.rtsLogHelper.doneMoving_1(this);
            return true;
        } else if (((::jint(this.movementAngle.getValue_0())) == angle)) {
            if (((dx > 0) && (this.movementAngle == this.angleFactory.LEFT))) {
                this.rtsLogHelper.movingLeft_1(this);
                return false;
            }
            if (((dx < 0) && (this.movementAngle == this.angleFactory.RIGHT))) {
                this.rtsLogHelper.movingRight_1(this);
                return false;
            }
            if (((dy > 0) && (this.movementAngle == this.angleFactory.UP))) {
                this.rtsLogHelper.movingUp_1(this);
                return false;
            }
            if (((dy < 0) && (this.movementAngle == this.angleFactory.DOWN))) {
                this.rtsLogHelper.movingDown_1(this);
                return false;
            }
            this.rtsLogHelper.currentMoveEnded_1(this);
            if (((this.movementAngle == this.angleFactory.LEFT) || (this.movementAngle == this.angleFactory.RIGHT))) {
                this.handleDeltalY_2(dx, dy);
            } else if (((this.movementAngle == this.angleFactory.UP) || (this.movementAngle == this.angleFactory.DOWN))) {
                this.handleDeltalX_2(dx, dy);
            }
            return true;
        } else {
            if ((nextUnvisitedPathGeographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
                if ((this.steeringInsideGeographicMapCellPosition != nextUnvisitedPathGeographicMapCellPosition)) {
                    if (((::Math.abs_1(dx) > ::Math.abs_1(dy)) && (dy != 0))) {
                        this.handleDeltalY_2(dx, dy);
                    } else if ((dx != 0)) {
                        this.handleDeltalX_2(dx, dy);
                    } else {
                        this.handleDeltalY_2(dx, dy);
                    }
                }
                local deltaAngle2 = (this.movementAngle.getValue_0() - angle);
                if ((deltaAngle2 > 0)) {
                    this.rtsLogHelper.rotateRight_1(this);
                    this.getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(this, ::Canvas.staticGet_RIGHT()));
                } else {
                    this.rtsLogHelper.rotateLeft_1(this);
                    this.getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(this, ::Canvas.staticGet_LEFT()));
                }
                return true;
            } else {
                this.rtsLogHelper.noRotation_1(this);
            }
            return false;
        }
    }
    

    function handleDeltalX_2(dx, dy) {
        local waypointBehaviorBase = this.waypointBehaviorBase;
        local nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0();
        if ((dx > 0)) {
            this.movementAngle = this.angleFactory.LEFT;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        } else {
            this.movementAngle = this.angleFactory.RIGHT;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        }
        this.rtsLogHelper.handle_2(this, this.movementAngle);
    }
    

    function handleDeltalY_2(dx, dy) {
        local waypointBehaviorBase = this.waypointBehaviorBase;
        local nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0();
        if ((dy > 0)) {
            this.movementAngle = this.angleFactory.UP;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        } else {
            this.movementAngle = this.angleFactory.DOWN;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        }
        this.rtsLogHelper.handle_2(this, this.movementAngle);
    }
    

    function trackToDXYTargetAngle_3(dx, dy, targetAngle) {
        local list = this.getUnitWaypointBehavior_0().getSteeringVisitorList_0();
        if ((list.size_0() > 0)) {
            for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
                local steeringVisitor = list.get_1(index);
                local anyType = steeringVisitor.visit_1(this);
                if ((anyType == null)) {
                    list.removeAt_1(index);
                }
            }
            this.fireOrMove_0();
        } else if (!this.turnTo_3(dx, dy, targetAngle)) {
            this.fireOrMove_0();
        }
    }
    

    function fireOrMove_0() {
        local gameKeyEventFactory = ::GameKeyEventFactory.getInstance_0();
        if (this.getUnitWaypointBehavior_0().needToMove_0()) {
            this.rtsLayer2LogHelper.steeringUp_1(this);
            if ((this.showMoreCaptionStates && !this.captionAnimationHelper.isShowing_0())) {
                this.captionAnimationHelper.update_2(::UnitLayer.staticGet_MOVE(), this.basicColorFactory.GREEN);
            }
            this.getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(this, ::Canvas.staticGet_UP()));
        } else {
            this.captionAnimationHelper.update_2(::CommonPhoneStrings.getInstance_0().FIRE, this.basicColorFactory.RED);
            this.rtsLayer2LogHelper.steeringFireOrStop_1(this);
            this.allStop_0();
            this.getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(this, ::Canvas.staticGet_KEY_NUM0()));
            ::TrackingEventHandler.getInstance_0().fireEvent_1(this.getTrackingEvent_0());
        }
    }
    

    function move_0() {
        try {
            local velocityProperties = this.getVehicleProperties_0().getVelocityProperties_0();
            local velocityXScaled = velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0();
            local velocityYScaled = velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0();
            this.getUnitWaypointBehavior_0().move_0();
            if (((velocityXScaled != 0) || (velocityYScaled != 0))) {
                this.getUnitWaypointBehavior_0().setMoving_1(true);
                local geographicMapCompositeInterface = this.allBinaryGameLayerManagerP;
                local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
                this.layerPartialCellPositionsUtil.getAllDXY_5(geographicMapInterface, this, ::jint(velocityXScaled), ::jint(velocityYScaled), ::UnitLayer.getPartialpositionlist_0());
                local cellPosition = ::DropCellPositionHistory.getInstance_0().getCellPositionWithDrop_1(::UnitLayer.getPartialpositionlist_0());
                if ((cellPosition == this.cellPositionFactory.NONE)) {
                    local tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
                    local tiledLayerUtil = ::TiledLayerUtil.getInstance_0();
                    local x = (this.x + ::jint(velocityXScaled));
                    local y = (this.y + ::jint(velocityYScaled));
                    x = tiledLayerUtil.keepOnMapX_3(tiledLayer, x, this.getWidth_0());
                    y = tiledLayerUtil.keepOnMapY_3(tiledLayer, y, this.getHeight_0());
                    this.setPosition_3(x, y, this.z);
                } else {
                    local allbinaryLayer = ::DropCellPositionHistory.getInstance_0().getLayerInterface_1(cellPosition);
                    this.getUnitWaypointBehavior_0().setMovingFromStopped_1(false);
                    this.getUnitWaypointBehavior_0().addBuildingChase_2(allbinaryLayer, cellPosition);
                }
            }
            if (this.getUnitWaypointBehavior_0().isMoving_0()) {
                ::TrackingEventHandler.getInstance_0().fireEvent_1(this.getTrackingEvent_0());
            } else {
                this.getUnitWaypointBehavior_0().setMovingFromStopped_1(false);
            }
            if ((this.getUnitWaypointBehavior_0().isMovingFromStopped_0() && this.isVisible_0())) {
                ::SecondaryPlayerQueueFactory.getInstance_0().add_1(this.moveSoundInterface);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "move", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function allStop_0() {
        local velocityProperties = this.getVehicleProperties_0().getVelocityProperties_0();
        velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
        velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0);
    }
    

    function paint_1(graphics) {
        if (this.isVisible_0()) {
            ::AdvancedRTSGameLayer.paint_1.call(this, graphics);
            local viewPosition = this.getViewPosition_0();
            local viewX = viewPosition.getX_0();
            local viewY = viewPosition.getY_0();
            this.decalAnimation.paintXY_3(graphics, viewX, viewY);
            this.rangeAnimation.paintXY_3(graphics, viewX, viewY);
            this.sensorRangeAnimation.paintXY_3(graphics, viewX, viewY);
            this.damageFloatersPaintableInterface.paint_1(graphics);
            this.healthBar.paint_1(graphics);
            this.captionAnimationHelper.paintXY_3(graphics, viewX, viewY);
            this.pathAnimation.paintXY_3(graphics, viewX, viewY);
            this.resourceAnimation.paintXY_3(graphics, viewX, viewY);
        }
    }
    

    function onBuildingEvent_1(event) {
        local buildingLayer = event.getRtsLayer_0();
        this.getUnitWaypointBehavior_0().moveAwayFromBuilding_1(buildingLayer);
    }
    

    function getVehicleProperties_0() {
        return this.vehicleProperties;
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
    

    function setDestroyed_1(destroyed) {
        this.logUtil.putF_3(this.commonStrings.START, this, "setDestroyed");
        ::AdvancedRTSGameLayer.setDestroyed_1.call(this, destroyed);
        if (this.isDestroyed_0()) {
            ::WaypointEventHandlerFactory.getInstance_1(this.getGroupInterface_0()[0]).removeListener_1(this.getUnitWaypointBehavior_0());
            ::TrackingEventHandler.getInstance_0().removeListener_1(this);
            ::BuildingEventHandler.getInstance_0().removeListener_1(this);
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
    

    function getLoad_0() {
        return this.resourceLoad;
    }
    

    function clearResourceAnimation_0() {
        this.resourceAnimation = ::NullIndexedAnimationFactory.getFactoryInstance_0().getInstance_1(0);
    }
    

    function setLoad_1(resource) {
        if ((resource > 0)) {
            this.resourceAnimation = this.initResourceAnimation;
        } else {
            this.clearResourceAnimation_0();
        }
        this.resourceLoad = resource;
    }
    

    function addLoad_1(resource) {
        this.resourceLoad = ::jint(this.resourceLoad + resource);
    }
    

    function handleCost_1(ownerLayer) {
        if ((this.getLoad_0() > 0)) {
            this.CAPITAL_EVENT.setValue_1(this.getLoad_0());
            ::CapitalEventHandlerFactory.getInstance_1(ownerLayer.getGroupInterface_0()[0]).fireEvent_1(this.CAPITAL_EVENT);
            this.setLoad_1(0);
        }
    }
    

    function createHudPaintable_0() {
        local rtsLayerHudPaintable = ::RTSLayerHudPaintable.getInstance_0();
        rtsLayerHudPaintable.setBasicColorP_1(this.allBinaryGameLayerManagerP.getForegroundBasicColor_0());
        rtsLayerHudPaintable.setRtsLayer_1(this);
        return rtsLayerHudPaintable;
    }
    

    function getHudPaintable_0() {
        local rtsLayerHudPaintable = ::RTSLayerHudPaintable.getInstance_0();
        return rtsLayerHudPaintable;
    }
    

    function getType_0() {
        return 1;
    }
    

    function getStaticType_0() {
        if (::UnitLayer.jclinitstate[0] != 3) ::jclinit(::UnitLayer);
        return 1;
    }
    

    function getUnitWaypointBehavior_0() {
        return this.getWaypointBehavior_0();
    }
    

    function getTrackingEvent_0() {
        return this.trackingEvent;
    }
    

    function getCaptionAnimationHelper_0() {
        return this.captionAnimationHelper;
    }
    

    function isSelfUpgradeable_0() {
        return false;
    }
    

    function getMaxResourceLoad_0() {
        return this.maxResourceLoad;
    }
    

    function getPartialpositionlist_0() {
        return ::UnitLayer.staticGet_partialPositionList();
    }
}



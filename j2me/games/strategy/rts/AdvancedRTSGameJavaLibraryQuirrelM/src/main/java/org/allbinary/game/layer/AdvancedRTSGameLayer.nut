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
// package org.allbinary.game.layer

::AdvancedRTSGameLayer <- class(::RTSLayer) {
    static jclassname = "AdvancedRTSGameLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " DestroyedEventListenerInterface ";
    shakeListener = null;
    vibration = null;
    duration = 0;
    parentLayer = null;
    waypointBehaviorBase = null;

    function initFields_AdvancedRTSGameLayer() {
        ;
        ;
        ;
        this.parentLayer = ::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER();
        this.waypointBehaviorBase = ::NullTickable.getInstance_0();
    }
    

    function createSimulated_0() {
        local nullAnimationInterfaceFactoryInterface = ::NullAnimationFactory.getFactoryInstance_0();
        local nullIndexedAnimationInterfaceFactoryInterface = ::NullIndexedAnimationFactory.getFactoryInstance_0();
        return ::AdvancedRTSGameLayer().jinit_AdvancedRTSGameLayer_18(::RemoteInfo.staticGet_REMOTE_INFO(), ::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER(), ::AdvancedRTSProperties.createPropertiesSimulated_0(), ::GroupFactory.getInstance_0().NULL_GROUP_ARRAY, ::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING, ::Health.staticGet_NULL_HEALTH(), ::NullRTSFormInputFactory.getInstance_0(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, ::NullIndexedAnimationFactory.getFactoryInstance_0(), ::RectangleFactory.staticGet_SINGLETON(), 0, 0, ::TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition_0());
    }
    

    function jinit_AdvancedRTSGameLayer_18(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition) {
        ::RTSLayer.jinit_RTSLayer_16.call(this, remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition);
        this.initFields_AdvancedRTSGameLayer();
        this.setVisible_1(false);
        this.setWaypointBehavior_1(::WaypointBehaviorBase().jinit_WaypointBehaviorBase_0());
        this.shakeListener = advancedRTSProperties.shakeListener;
        this.vibration = advancedRTSProperties.vibration;
        this.duration = advancedRTSProperties.duration;
        this.setParentLayer_1(parentLayer);
        return this;
    }
    

    function updateWaypointBehavior_1(geographicMapInterface) {
        ::RTSLayer.updateWaypointBehavior_1.call(this, geographicMapInterface);
        this.getWaypointBehavior_0().getWaypoint_0().setAllBinaryGameLayerManager_1(this.allBinaryGameLayerManagerP);
    }
    

    function initVisibility_1(rtsPlayerLayerInterface) {
        local advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface;
        if ((advancedRTSPlayerLayerInterface.isLocalPlayer_0() || (advancedRTSPlayerLayerInterface.getGameType_0() == ::GameTypeFactory.getInstance_0().BOT))) {
            this.setVisible_1(true);
        } else {
            this.setVisible_1(false);
        }
    }
    

    function construct_1(rtsPlayerLayerInterface) {
        ::RTSLayer.construct_1.call(this, rtsPlayerLayerInterface);
        this.initVisibility_1(rtsPlayerLayerInterface);
        ::BuildingEventHandler.getInstance_0().addListenerInterface_1(this.getWaypointBehavior_0().getWaypoint_0());
    }
    

    function setDestroyed_1(destroyed) {
        ::RTSLayer.setDestroyed_1.call(this, destroyed);
        if (this.isDestroyed_0()) {
            ::BuildingEventHandler.getInstance_0().removeListener_1(this.getWaypointBehavior_0().getWaypoint_0());
            ::BuildingEventHandler.getInstance_0().removeListener_1(this);
            ::DestroyedEventHandler.getInstance_0().addListener_1(this);
            ::RTSLayerUtil.getInstance_0().destroyAndClear_1(this.getWaypointBehavior_0().getOwnedWaypointList_0());
        }
    }
    

    function getParentLayer_0() {
        return this.parentLayer;
    }
    

    function setParentLayer_1(parentLayer) {
        this.parentLayer = parentLayer;
    }
    

    function getWaypointBehavior_0() {
        return this.waypointBehaviorBase;
    }
    

    function setWaypointBehavior_1(unitWaypointHelper) {
        this.waypointBehaviorBase = unitWaypointHelper;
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
        if ((this.parentLayer != ::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER())) {
            local parentAdvancedRTSGameLayer = this.parentLayer;
            if ((parentAdvancedRTSGameLayer.getType_0() != 1)) {
                return true;
            }
        }
        return false;
    }
    

    function isWaypointListEmptyOrOnlyTargets_0() {
        if ((this.getType_0() != 1)) {
            return true;
        }
        return false;
    }
    

    function buildingChase_2(allbinaryLayer, cellPosition) {
        local geographicMapCellPosition = this.getCurrentGeographicMapCellPosition_0();
        local buildingDirection = ::GeographicMapDirectionUtil.getInstance_0().getDirectionFromCellPositionToAdjacentCellPosition_2(geographicMapCellPosition, cellPosition);
        local angleInfo = this.getRotationAnimationInterface_0().getAngleInfoP_0();
        local angle = ::FrameUtil.getInstance_0().adjustAngleToFrameAngle_1(::jint(::jint(angleInfo.getAngle_0()) + 90));
        local gameKeyEventFactory = ::GameKeyEventFactory.getInstance_0();
        if ((buildingDirection == ::DirectionFactory.getInstance_0().UP)) {
            this.rtsLayer2LogHelper.buildingAbove_1(this);
            if (((angle > 180) && (angle < 360))) {
                this.rtsLayer2LogHelper.buildingChaseLeft_2(this, angle);
                this.getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(this, ::Canvas.staticGet_LEFT()));
                if ((angle <= 190)) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseRight_2(this, angle);
                this.getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(this, ::Canvas.staticGet_RIGHT()));
                if ((angle >= 170)) {
                    return true;
                }
            }
        } else if ((buildingDirection == ::DirectionFactory.getInstance_0().DOWN)) {
            this.rtsLayer2LogHelper.buildingDown_1(this);
            if (((angle > 180) && (angle < 360))) {
                this.rtsLayer2LogHelper.buildingChaseLeft_2(this, angle);
                this.getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(this, ::Canvas.staticGet_RIGHT()));
                if ((angle > 315)) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseRight_2(this, angle);
                this.getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(this, ::Canvas.staticGet_LEFT()));
                if ((angle < 45)) {
                    return true;
                }
            }
        } else if ((buildingDirection == ::DirectionFactory.getInstance_0().LEFT)) {
            this.rtsLayer2LogHelper.buildingLeft_0();
            if (((angle > 90) && (angle < 270))) {
                this.rtsLayer2LogHelper.buildingChaseDown_2(this, angle);
                this.getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(this, ::Canvas.staticGet_LEFT()));
                if ((angle < 135)) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseUp_2(this, angle);
                this.getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(this, ::Canvas.staticGet_RIGHT()));
                if ((angle > 45)) {
                    return true;
                }
            }
        } else if ((buildingDirection == ::DirectionFactory.getInstance_0().RIGHT)) {
            this.rtsLayer2LogHelper.buildingRight_0();
            if (((angle > 90) && (angle < 270))) {
                this.rtsLayer2LogHelper.buildingChaseDown_2(this, angle);
                this.getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(this, ::Canvas.staticGet_RIGHT()));
                if ((angle > 225)) {
                    return true;
                }
            } else {
                this.rtsLayer2LogHelper.buildingChaseUp_2(this, angle);
                this.getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(this, ::Canvas.staticGet_LEFT()));
                if (((angle < 315) && (angle > 180))) {
                    return true;
                }
            }
        } else {
            return true;
        }
        return false;
    }
    

    function getSurroundingGeographicMapCellPositionList_0() {
        local geographicMapCompositeInterface = this.allBinaryGameLayerManagerP;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        this.geographicMapCellPositionAreaBase.update_1(geographicMapInterface);
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0();
    }
    

    function setSelected_1(selected) {
        ::RTSLayer.setSelected_1.call(this, selected);
        if (this.debug) {
            if (selected) {
                this.waypointLogHelperP = ::WaypointSelectedLogHelper.getInstance_0();
                this.waypoint2LogHelperP = ::Waypoint2SelectedLogHelper.getInstance_0();
                this.waypointRunnableLogHelperP = ::WaypointRunnableSelectedLogHelper.getInstance_0();
            } else {
                this.waypointLogHelperP = ::WaypointLogHelper.getInstance_0();
                this.waypoint2LogHelperP = ::Waypoint2LogHelper.getInstance_0();
                this.waypointRunnableLogHelperP = ::WaypointRunnableLogHelper.getInstance_0();
            }
        }
    }
    

    function onDestroyed_1(destroyedEvent) {
        try {
            local layerInterface = destroyedEvent.getLayerInterface_0();
            if ((layerInterface == this)) {
                ::DestroyedEventHandler.getInstance_0().removeListener_1(this);
                local waypoint = this.getWaypointBehavior_0().getWaypoint_0();
                waypoint.reset_0();
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "onDestroyed", e);
            } else {
                throw jcaught0;
            }
        }
    }
}



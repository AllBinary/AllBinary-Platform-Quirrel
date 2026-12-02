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
// package org.allbinary.game.layer.waypoint

::WaypointLayer <- class(::AdvancedRTSGameLayer) {
    static jclassname = "WaypointLayer";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";

    function initFields_WaypointLayer() {
    }
    

    function jinit_WaypointLayer_10(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y) {
        ::AdvancedRTSGameLayer.jinit_AdvancedRTSGameLayer_18.call(this, remoteInfo, parentLayer, ::AdvancedRTSProperties.createProperties_0(), groupInterface, rootName, name, ::Health().jinit_Health_1(1000), ::NullRTSFormInputFactory.getInstance_0(), animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, ::TileLayerPositionIntoViewPosition().jinit_TileLayerPositionIntoViewPosition_0());
        this.initFields_WaypointLayer();
        this.setCollidableInferface_1(::CollidableWaypointBehavior().jinit_CollidableWaypointBehavior_1(true));
        this.getWaypointBehavior_0().setWaypoint_1(::Waypoint().jinit_Waypoint_2(this, ::AttackSound.getInstance_0()));
        this.setAnimationInterface_1(this.indexedButShouldBeRotationAnimationInterface);
        return this;
    }
    

    function construct_1(rtsPlayerLayerInterface) {
        this.percentCompleteP = 100;
        this.initVisibility_1(rtsPlayerLayerInterface);
    }
    

    function paint_1(graphics) {
        if (this.isVisible_0()) {
            ::AdvancedRTSGameLayer.paint_1.call(this, graphics);
        }
    }
    

    function processTick_1(allBinaryLayerManager) {
        try {
            this.indexedButShouldBeRotationAnimationInterface.nextFrame_0();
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
    

    function damage_2(damage, damageType) {
    }
    

    function getDamage_1(damageType) {
        return 0;
    }
    

    function setDestroyed_1(destroyed) {
        ::AdvancedRTSGameLayer.setDestroyed_1.call(this, destroyed);
        if (this.isDestroyed_0()) {
            ::WaypointCellPositionHistory.getInstance_0().removeLayer_1(this);
        }
    }
    

    function getType_0() {
        return ::WaypointLayer.getStaticType_0();
    }
    

    function getStaticType_0() {
        return 4;
    }
    

    function isSelfUpgradeable_0() {
        return false;
    }
}



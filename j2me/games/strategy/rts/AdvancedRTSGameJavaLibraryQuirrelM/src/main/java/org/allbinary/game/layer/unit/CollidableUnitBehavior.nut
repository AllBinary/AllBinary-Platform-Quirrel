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

::CollidableUnitBehavior <- class(::CollidableRTSBehavior) {
    static jclassname = "CollidableUnitBehavior";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " ";
    layerPartialCellPositionsUtil = null;
    simpleSteeringVisitor = null;

    function initFields_CollidableUnitBehavior() {
        this.layerPartialCellPositionsUtil = ::LayerPartialCellPositionsUtil.getInstance_0();
        this.simpleSteeringVisitor = ::CollidableUnitBehavior_SimpleSteeringVisitor().jinit_CollidableUnitBehavior_SimpleSteeringVisitor_1(this);
    }
    

    function jinit_CollidableUnitBehavior_1(collidable) {
        ::CollidableRTSBehavior.jinit_CollidableRTSBehavior_1.call(this, collidable);
        this.initFields_CollidableUnitBehavior();
        return this;
    }
    

    function collideNone_2(ownerLayer, collidableInterfaceCompositeInterface) {
        this.chase_2(ownerLayer, collidableInterfaceCompositeInterface);
        local rtsLayer = collidableInterfaceCompositeInterface;
        if ((rtsLayer.getType_0() == ::UnitLayer.getStaticType_0())) {
            this.collideUnit_2(ownerLayer, rtsLayer);
        }
    }
    

    function steer_2(ownerLayer, collidableInterfaceCompositeInterface) {
        local ownerUnitLayer = ownerLayer;
        local unitLayer = collidableInterfaceCompositeInterface;
        local angleInfo2 = unitLayer.getRotationAnimationInterface_0().getAngleInfoP_0();
        local angleInfo = ownerUnitLayer.getRotationAnimationInterface_0().getAngleInfoP_0();
        local angle = ::jint(angleInfo.getAngle_0() - angleInfo2.getAngle_0());
        if (((angle < 90) || (angle > 270))) {
            return true;
        } else if (((angle >= 90) || (angle <= 270))) {
            ownerUnitLayer.getGameKeyEventList_0().add_1(::GameKeyEventFactory.getInstance_0().getInstanceForKey_2(ownerUnitLayer, ::Canvas.staticGet_RIGHT()));
            return false;
        }
        throw ::Exception().jinit_Exception_1("Error");
    }
    

    function chase_2(ownerLayer, collidableInterfaceCompositeInterface) {
        local rtsLayer = collidableInterfaceCompositeInterface;
        if ((rtsLayer.getType_0() == ::UnitLayer.getStaticType_0())) {
            if (!::jcall(this.simpleSteeringVisitor.getList_0(), "contains_1", collidableInterfaceCompositeInterface)) {
                this.simpleSteeringVisitor.getList_0().add_1(collidableInterfaceCompositeInterface);
            }
            local ownerUnitLayer = ownerLayer;
            local list = ownerUnitLayer.getUnitWaypointBehavior_0().getSteeringVisitorList_0();
            if (!::jcall(list, "contains_1", this.simpleSteeringVisitor)) {
                list.add_1(this.simpleSteeringVisitor);
            }
        }
    }
    

    function collideUnit_2(ownerLayer, unitLayer) {
        local ownerUnitLayer = ownerLayer;
        local partialPositionList = ::UnitLayer.getPartialpositionlist_0();
        local geographicMapCompositeInterface = ownerUnitLayer.allBinaryGameLayerManagerP;
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        local basicGeographicMap = geographicMapInterface;
        local dropCellPositionHistory = ::DropCellPositionHistory.getInstance_0();
        local tiledLayerUtil = ::TiledLayerUtil.getInstance_0();
        local tiledLayer = basicGeographicMap.getAllBinaryTiledLayer_0();
        if (((ownerLayer.getXP_0() < unitLayer.getXP_0()) && (ownerLayer.getX2_0() > unitLayer.getXP_0()))) {
            local diff = ::jint(ownerLayer.getWidth_0() + 1);
            this.layerPartialCellPositionsUtil.getAllDXY_5(basicGeographicMap, ownerLayer, ::jint(-diff), 0, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop_1(partialPositionList)) {
                local x = ::jint(unitLayer.getXP_0() - diff);
                local y = ownerLayer.getYP_0();
                x = tiledLayerUtil.keepOnMapX_3(tiledLayer, x, ownerLayer.getWidth_0());
                y = tiledLayerUtil.keepOnMapY_3(tiledLayer, y, ownerLayer.getHeight_0());
                ownerLayer.setPosition_3(x, y, ownerLayer.getZP_0());
            }
            this.layerPartialCellPositionsUtil.getAllDXY_5(basicGeographicMap, unitLayer, diff, 0, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop_1(partialPositionList)) {
                local x = ::jint(unitLayer.getXP_0() + diff);
                local y = unitLayer.getYP_0();
                x = tiledLayerUtil.keepOnMapX_3(tiledLayer, x, unitLayer.getWidth_0());
                y = tiledLayerUtil.keepOnMapY_3(tiledLayer, y, unitLayer.getHeight_0());
                unitLayer.setPosition_3(x, y, unitLayer.getZP_0());
            }
        }
        if (((ownerLayer.getYP_0() < unitLayer.getYP_0()) && (ownerLayer.getY2_0() > unitLayer.getYP_0()))) {
            local diff = ::jint(ownerLayer.getHeight_0() + 1);
            this.layerPartialCellPositionsUtil.getAllDXY_5(basicGeographicMap, ownerLayer, 0, ::jint(-diff), partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop_1(partialPositionList)) {
                local x = ownerLayer.getXP_0();
                local y = ::jint(unitLayer.getYP_0() - diff);
                x = tiledLayerUtil.keepOnMapX_3(tiledLayer, x, ownerLayer.getWidth_0());
                y = tiledLayerUtil.keepOnMapY_3(tiledLayer, y, ownerLayer.getHeight_0());
                ownerLayer.setPosition_3(x, y, ownerLayer.getZP_0());
            }
            this.layerPartialCellPositionsUtil.getAllDXY_5(basicGeographicMap, unitLayer, 0, diff, partialPositionList);
            if (!dropCellPositionHistory.anyCellPositionWithDrop_1(partialPositionList)) {
                local x = unitLayer.getXP_0();
                local y = ::jint(unitLayer.getYP_0() + diff);
                x = tiledLayerUtil.keepOnMapX_3(tiledLayer, x, unitLayer.getWidth_0());
                y = tiledLayerUtil.keepOnMapY_3(tiledLayer, y, unitLayer.getHeight_0());
                unitLayer.setPosition_3(x, y, unitLayer.getZP_0());
            }
        }
    }
}

::CollidableUnitBehavior_SimpleSteeringVisitor <- class(::SteeringVisitor) {
    static jclassname = "CollidableUnitBehavior_SimpleSteeringVisitor";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " ";
    jouter = null;

    function initFields_CollidableUnitBehavior_SimpleSteeringVisitor() {
            ;
    }
        

        function visit_1(anyType) {
            local logUtil = ::LogUtil.getInstance_0();
            try {
                local ownerLayer = anyType;
                if ((this.getList_0().size_0() > 0)) {
                    local allbinaryLayer = this.getList_0().get_1(0);
                    local clear = this.jouter.steer_2(ownerLayer, allbinaryLayer);
                    if (clear) {
                        this.getList_0().clear_0();
                        return ::NullUtil.getInstance_0().NULL_OBJECT;
                    }
                    return ::BooleanFactory.getInstance_0().TRUE;
                }
                return ::NullUtil.getInstance_0().NULL_OBJECT;
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, this, "visit", e);
                return ::NullUtil.getInstance_0().NULL_OBJECT;
                } else {
                    throw jcaught0;
                }
            }
        }
        

        function jinit_CollidableUnitBehavior_SimpleSteeringVisitor_1(jouter) {
            ::SteeringVisitor.jinit_SteeringVisitor_0.call(this);
            this.initFields_CollidableUnitBehavior_SimpleSteeringVisitor();
            this.jouter = jouter;
            return this;
        }
}



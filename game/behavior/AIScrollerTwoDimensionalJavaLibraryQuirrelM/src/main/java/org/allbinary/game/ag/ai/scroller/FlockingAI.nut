/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.ag.ai.scroller

::FlockingAI <- class(::BasicAI) {
    static jclassname = "FlockingAI";
    static jpackage = "org.allbinary.game.ag.ai.scroller";
    static jinterfaces = " ";
    allowedDistance = 0;

    function initFields_FlockingAI() {
        ;
    }
    

    function jinit_FlockingAI_3(hashtable, ownerLayerInterface, gameInput) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_FlockingAI();
        local allowedDistance = hashtable.get_1(::BasePatrolAI.staticGet_MAX_DISTANCE());
        this.allowedDistance = ::jcall(allowedDistance, "intValue_0");
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        local maxDistance = 0;
        local farAllbinaryLayer = ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER();
        local groupLayerManagerListener = ::GroupLayerManagerListener.getInstance_0();
        local list = groupLayerManagerListener.getList_1(::BasicGroupFactory.getInstance_0().ENEMY);
        local size = list.size_0();
        local allBinaryLayer = null;
        local ownerLayerInterface = null;
        for (local index = 0; (index < size); index++) {
            allBinaryLayer = list.get_1(index);
            if ((allBinaryLayer.getType_0() != ::WeaponLayer.getStaticType_0())) {
                local distance = this.getXYDistance_1(allBinaryLayer);
                if ((distance > maxDistance)) {
                    maxDistance = distance;
                    farAllbinaryLayer = allBinaryLayer;
                    if ((distance > this.allowedDistance)) {
                        break;
                    }
                }
            }
        }
        if ((maxDistance > this.allowedDistance)) {
            if ((farAllbinaryLayer != ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER())) {
                ownerLayerInterface = this.getOwnerLayerInterface_0();
                if ((farAllbinaryLayer.getXP_0() < ownerLayerInterface.getXP_0())) {
                    this.processKeyAI_1(::Canvas.staticGet_LEFT());
                } else if ((farAllbinaryLayer.getXP_0() > ownerLayerInterface.getXP_0())) {
                    this.processKeyAI_1(::Canvas.staticGet_RIGHT());
                } else if ((farAllbinaryLayer.getYP_0() > ownerLayerInterface.getYP_0())) {
                    this.processKeyAI_1(::Canvas.staticGet_UP());
                } else if ((farAllbinaryLayer.getYP_0() < ownerLayerInterface.getYP_0())) {
                    this.processKeyAI_1(::Canvas.staticGet_DOWN());
                }
            }
        }
    }
    

    function getXYDistance_1(allBinaryLayer) {
        local ownerLayerInterface = this.getOwnerLayerInterface_0();
        local xTotalDistance = ::jint((::jint(allBinaryLayer.getXP_0() + allBinaryLayer.getHalfWidth_0())) - (::jint(ownerLayerInterface.getXP_0() + ownerLayerInterface.getHalfWidth_0())));
        local yTotalDistance = ::jint((::jint(allBinaryLayer.getYP_0() + allBinaryLayer.getHalfHeight_0())) - (::jint(ownerLayerInterface.getYP_0() + ownerLayerInterface.getHalfHeight_0())));
        local mathUtil = ::MathUtil.getInstance_0();
        local totalDistance = ::jint(mathUtil.abs_1(xTotalDistance) + mathUtil.abs_1(yTotalDistance));
        return totalDistance;
    }
}



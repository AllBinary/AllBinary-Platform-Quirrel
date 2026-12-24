/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::NullPathFindingLayer <- class(::JObject) {
    static jclassname = "NullPathFindingLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " PathFindingLayerInterface ";
    static jclinitstate = [0, "NullPathFindingLayer"];

    function initFields_NullPathFindingLayer() {
    }

    function jinit_NullPathFindingLayer_0() {
        if (::NullPathFindingLayer.jclinitstate[0] != 3) ::jclinit(::NullPathFindingLayer);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullPathFindingLayer();
        return this;
    }
    function staticGet_NULL_PATH_FINDING_LAYER() {
        if (::NullPathFindingLayer.jclinitstate[0] != 3) {
            ::jclinit(::NullPathFindingLayer);
            if (!("NullPathFindingLayer.NULL_PATH_FINDING_LAYER" in ::jstatic)) {
                ::jstatic["NullPathFindingLayer.NULL_PATH_FINDING_LAYER"] <- null;
                ::jstatic["NullPathFindingLayer.NULL_PATH_FINDING_LAYER"] <- ::NullPathFindingLayer().jinit_NullPathFindingLayer_0();
            }
        }
        return ::jstatic["NullPathFindingLayer.NULL_PATH_FINDING_LAYER"];
    }
    function staticSet_NULL_PATH_FINDING_LAYER(value) {
        if (::NullPathFindingLayer.jclinitstate[0] != 3) ::jclinit(::NullPathFindingLayer);
        ::jstatic["NullPathFindingLayer.NULL_PATH_FINDING_LAYER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullPathFindingLayer, ["NULL_PATH_FINDING_LAYER"]);
    }
    

    function getName_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getEndGeographicMapCellPositionList_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function shouldHandleStartSameAsEnd_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getGeographicMapCellPositionArea_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getHudPaintable_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function handleCost_1(ownerLayer) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getParentLayer_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getRTSLayer2LogHelper_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setTarget_1(targetGameLayer) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function init_2(geographicMapCellHistory, geographicMapCellPositionBasicArrayList) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getMoveOutOfBuildAreaPath_1(geographicMapCellPosition) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setClosestGeographicMapCellHistory_1(pathsList) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function teleportTo_1(geographicMapCellPosition) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setLoad_1(resource) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getSurroundingGeographicMapCellPositionList_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isSelected_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function shouldAddWaypointFromBuilding_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isShowMoreCaptionStates_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function trackTo_1(reason) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function trackToDXY_2(dx, dy) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function buildingChase_2(allbinaryLayer, cellPosition) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getTrackingEvent_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function allStop_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isWaypointListEmptyOrOnlyTargets_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCurrentGeographicMapCellPosition_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getTopLeftGeographicMapCellPosition_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getCaptionAnimationHelper_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getWaypointBehavior_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getWaypointLogHelper_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getWaypoint2LogHelper_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getWaypointRunnableLogHelper_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getGroupInterface_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isDestroyed_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getSourceId_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}



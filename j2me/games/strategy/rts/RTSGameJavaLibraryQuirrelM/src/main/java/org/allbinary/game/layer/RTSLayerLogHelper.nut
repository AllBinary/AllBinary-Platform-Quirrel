/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::RTSLayerLogHelper <- class(::JObject) {
    static jclassname = "RTSLayerLogHelper";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "RTSLayerLogHelper"];

    function initFields_RTSLayerLogHelper() {
    }

    function jinit_RTSLayerLogHelper_0() {
        if (::RTSLayerLogHelper.jclinitstate[0] != 3) ::jclinit(::RTSLayerLogHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RTSLayerLogHelper();
        return this;
    }
    function staticGet_instance() {
        if (::RTSLayerLogHelper.jclinitstate[0] != 3) {
            ::jclinit(::RTSLayerLogHelper);
            if (!("RTSLayerLogHelper.instance" in ::jstatic)) {
                ::jstatic["RTSLayerLogHelper.instance"] <- null;
                ::jstatic["RTSLayerLogHelper.instance"] <- ::RTSLayerLogHelper().jinit_RTSLayerLogHelper_0();
            }
        }
        return ::jstatic["RTSLayerLogHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::RTSLayerLogHelper.jclinitstate[0] != 3) ::jclinit(::RTSLayerLogHelper);
        ::jstatic["RTSLayerLogHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RTSLayerLogHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::RTSLayerLogHelper.staticGet_instance();
    }
    

    function setClosestGeographicMapCellHistory_2(associatedAdvancedRTSGameLayer, pathsList) {
    }
    

    function trackTo_5(associatedAdvancedRTSGameLayer, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason) {
    }
    

    function turnTo_8(associatedAdvancedRTSGameLayer, dx, dy, angleInfo, angle, movementAngle, evading, targetAngle) {
    }
    

    function doneMoving_1(associatedAdvancedRTSGameLayer) {
    }
    

    function closeEnough_1(associatedAdvancedRTSGameLayer) {
    }
    

    function movingLeft_1(associatedAdvancedRTSGameLayer) {
    }
    

    function movingRight_1(associatedAdvancedRTSGameLayer) {
    }
    

    function movingUp_1(associatedAdvancedRTSGameLayer) {
    }
    

    function movingDown_1(associatedAdvancedRTSGameLayer) {
    }
    

    function currentMoveEnded_1(associatedAdvancedRTSGameLayer) {
    }
    

    function evade_1(associatedAdvancedRTSGameLayer) {
    }
    

    function rotateLeft_1(associatedAdvancedRTSGameLayer) {
    }
    

    function rotateRight_1(associatedAdvancedRTSGameLayer) {
    }
    

    function handle_2(associatedAdvancedRTSGameLayer, movementAngle) {
    }
    

    function noRotation_1(associatedAdvancedRTSGameLayer) {
    }
    

    function notOnPath_4(associatedAdvancedRTSGameLayer, geographicMapCellHistory, currentGeographicMapCellPosition, pathList) {
    }
}



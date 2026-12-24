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

::RTSLayerSelectedLogHelper <- class(::RTSLayerLogHelper) {
    static jclassname = "RTSLayerSelectedLogHelper";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "RTSLayerSelectedLogHelper"];
    logUtil = null;
    commonSeps = null;
    positionStrings = null;
    TRACKTO_TURNTO = null;

    function initFields_RTSLayerSelectedLogHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.positionStrings = ::PositionStrings.getInstance_0();
        this.TRACKTO_TURNTO = "trackTo:turnTo";
    }

    function jinit_RTSLayerSelectedLogHelper_0() {
        if (::RTSLayerSelectedLogHelper.jclinitstate[0] != 3) ::jclinit(::RTSLayerSelectedLogHelper);
        ::RTSLayerLogHelper.jinit_RTSLayerLogHelper_0.call(this);
        this.initFields_RTSLayerSelectedLogHelper();
        return this;
    }
    function staticGet_instanceC() {
        if (::RTSLayerSelectedLogHelper.jclinitstate[0] != 3) {
            ::jclinit(::RTSLayerSelectedLogHelper);
            if (!("RTSLayerSelectedLogHelper.instanceC" in ::jstatic)) {
                ::jstatic["RTSLayerSelectedLogHelper.instanceC"] <- null;
                ::jstatic["RTSLayerSelectedLogHelper.instanceC"] <- ::RTSLayerSelectedLogHelper().jinit_RTSLayerSelectedLogHelper_0();
            }
        }
        return ::jstatic["RTSLayerSelectedLogHelper.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::RTSLayerSelectedLogHelper.jclinitstate[0] != 3) ::jclinit(::RTSLayerSelectedLogHelper);
        ::jstatic["RTSLayerSelectedLogHelper.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RTSLayerSelectedLogHelper, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::RTSLayerSelectedLogHelper.staticGet_instanceC();
    }
    

    function setClosestGeographicMapCellHistory_2(associatedAdvancedRTSGameLayer, pathsList) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(::CommonLabels.getInstance_0().START);
        stringBuffer.appendint_1(pathsList.size_0());
        stringBuffer.append_1(" -> ");
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", pathsList));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: setClosestGeographicMapCellHistory");
    }
    

    function trackTo_5(associatedAdvancedRTSGameLayer, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", nextUnvisitedPathGeographicMapCellPosition));
        stringBuffer.append_1(this.positionStrings.DX_LABEL);
        stringBuffer.appendint_1(dx);
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(this.positionStrings.DY_LABEL);
        stringBuffer.appendint_1(dy);
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(reason);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "selected: trackTo");
    }
    

    function turnTo_8(associatedAdvancedRTSGameLayer, dx, dy, angleInfo, angle, movementAngle, evading, targetAngle) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0"));
        stringBuffer.append_1(" steering - ");
        stringBuffer.append_1(this.positionStrings.DX_LABEL);
        stringBuffer.appendint_1(dx);
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(this.positionStrings.DY_LABEL);
        stringBuffer.appendint_1(dy);
        stringBuffer.append_1(" angle: ");
        stringBuffer.appendint_1(angle);
        stringBuffer.append_1(" movementAngle: ");
        stringBuffer.append_1(movementAngle.name);
        stringBuffer.append_1(this.commonSeps.FORWARD_SLASH);
        stringBuffer.appendshort_1(movementAngle.getValue_0());
        if ((angleInfo != null)) {
            local angleIncrement = angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0();
            stringBuffer.append_1(" angleIncrement: ");
            stringBuffer.appendshort_1(angleIncrement);
        }
        stringBuffer.append_1(" Evading: ");
        stringBuffer.appendboolean_1(evading);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function doneMoving_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" steering - done moving 0,0"), "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function closeEnough_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" steering - close enough"), "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function movingLeft_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" steering - allow movingLeft"), "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function movingRight_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" steering - allow movingRight"), "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function movingUp_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" steering - allow movingUp"), "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function movingDown_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" steering - allow movingDown"), "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function currentMoveEnded_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" steering - correct angle, but movement not needed for current deltas so reseting movement angle"), "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function evade_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" steering - evade"), "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function rotateLeft_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" steering - rotating left"), "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function rotateRight_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" steering - rotating right"), "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function handle_2(associatedAdvancedRTSGameLayer, movementAngle) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" steering - movementAngle: ").append_1(movementAngle.name).append_1(this.commonSeps.FORWARD_SLASH).appendshort_1(movementAngle.getValue_0()), "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function noRotation_1(associatedAdvancedRTSGameLayer) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(" steering - Do not rotate"), "toString_0"), this, this.TRACKTO_TURNTO);
    }
    

    function notOnPath_4(associatedAdvancedRTSGameLayer, geographicMapCellHistory, currentGeographicMapCellPosition, pathList) {
        local stringUtil = ::StringUtil.getInstance_0();
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(associatedAdvancedRTSGameLayer, "getName_0")).append_1(::CommonSeps.getInstance_0().SPACE).appendint_1(geographicMapCellHistory.getTotalVisited_0()).append_1(::CommonSeps.getInstance_0().SPACE).append_1(::jcall(stringUtil, "toString_1", currentGeographicMapCellPosition)).append_1(" - trying to move but not on path: ").append_1(::jcall(stringUtil, "toString_1", pathList)), "toString_0"), this, "turnTo");
    }
}



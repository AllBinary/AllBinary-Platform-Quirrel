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

::RTSLayer2SelectedLogHelper <- class(::RTSLayer2LogHelper) {
    static jclassname = "RTSLayer2SelectedLogHelper";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "RTSLayer2SelectedLogHelper"];
    logUtil = null;
    TRACK_TO_FIRE_OR_MOVE = null;
    BUILDING_CHASE = null;

    function initFields_RTSLayer2SelectedLogHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.TRACK_TO_FIRE_OR_MOVE = "trackTo:fireOrMove";
        this.BUILDING_CHASE = "buildingChase";
    }

    function jinit_RTSLayer2SelectedLogHelper_0() {
        if (::RTSLayer2SelectedLogHelper.jclinitstate[0] != 3) ::jclinit(::RTSLayer2SelectedLogHelper);
        ::RTSLayer2LogHelper.jinit_RTSLayer2LogHelper_0.call(this);
        this.initFields_RTSLayer2SelectedLogHelper();
        return this;
    }
    function staticGet_instanceC() {
        if (::RTSLayer2SelectedLogHelper.jclinitstate[0] != 3) {
            ::jclinit(::RTSLayer2SelectedLogHelper);
            if (!("RTSLayer2SelectedLogHelper.instanceC" in ::jstatic)) {
                ::jstatic["RTSLayer2SelectedLogHelper.instanceC"] <- null;
                ::jstatic["RTSLayer2SelectedLogHelper.instanceC"] <- ::RTSLayer2SelectedLogHelper().jinit_RTSLayer2SelectedLogHelper_0();
            }
        }
        return ::jstatic["RTSLayer2SelectedLogHelper.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::RTSLayer2SelectedLogHelper.jclinitstate[0] != 3) ::jclinit(::RTSLayer2SelectedLogHelper);
        ::jstatic["RTSLayer2SelectedLogHelper.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RTSLayer2SelectedLogHelper, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::RTSLayer2SelectedLogHelper.staticGet_instanceC();
    }
    

    function steeringUp_1(pathFindingLayerInterface) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(pathFindingLayerInterface, "getName_0")).append_1(" steering - Up"), "toString_0"), this, this.TRACK_TO_FIRE_OR_MOVE);
    }
    

    function steeringFireOrStop_1(pathFindingLayerInterface) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(pathFindingLayerInterface, "getName_0")).append_1(" steering - Fire/All Stop"), "toString_0"), this, this.TRACK_TO_FIRE_OR_MOVE);
    }
    

    function buildingAbove_1(pathFindingLayerInterface) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(pathFindingLayerInterface, "getName_0")).append_1(" Building Above"), "toString_0"), this, this.BUILDING_CHASE);
    }
    

    function buildingChaseLeft_2(pathFindingLayerInterface, angle) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(pathFindingLayerInterface, "getName_0")).append_1(" steering - Going Left: ").appendint_1(angle), "toString_0"), this, this.BUILDING_CHASE);
    }
    

    function buildingChaseRight_2(pathFindingLayerInterface, angle) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(pathFindingLayerInterface, "getName_0")).append_1(" steering - Going Right: ").appendint_1(angle), "toString_0"), this, this.BUILDING_CHASE);
    }
    

    function buildingDown_1(pathFindingLayerInterface) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(pathFindingLayerInterface, "getName_0")).append_1(" Building Below"), "toString_0"), this, this.BUILDING_CHASE);
    }
    

    function buildingChaseDown_2(pathFindingLayerInterface, angle) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(pathFindingLayerInterface, "getName_0")).append_1(" steering - Going Down: ").appendint_1(angle), "toString_0"), this, this.BUILDING_CHASE);
    }
    

    function buildingChaseUp_2(pathFindingLayerInterface, angle) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(pathFindingLayerInterface, "getName_0")).append_1(" steering - Going Up: ").appendint_1(angle), "toString_0"), this, this.BUILDING_CHASE);
    }
    

    function buildingLeft_1(pathFindingLayerInterface) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(pathFindingLayerInterface, "getName_0")).append_1(" Building Left"), "toString_0"), this, this.BUILDING_CHASE);
    }
    

    function buildingRight_1(pathFindingLayerInterface) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(pathFindingLayerInterface, "getName_0")).append_1(" Building Right"), "toString_0"), this, this.BUILDING_CHASE);
    }
}



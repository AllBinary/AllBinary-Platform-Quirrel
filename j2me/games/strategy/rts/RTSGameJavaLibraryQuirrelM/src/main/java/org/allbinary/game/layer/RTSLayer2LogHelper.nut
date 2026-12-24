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

::RTSLayer2LogHelper <- class(::JObject) {
    static jclassname = "RTSLayer2LogHelper";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "RTSLayer2LogHelper"];

    function initFields_RTSLayer2LogHelper() {
    }

    function jinit_RTSLayer2LogHelper_0() {
        if (::RTSLayer2LogHelper.jclinitstate[0] != 3) ::jclinit(::RTSLayer2LogHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RTSLayer2LogHelper();
        return this;
    }
    function staticGet_instance() {
        if (::RTSLayer2LogHelper.jclinitstate[0] != 3) {
            ::jclinit(::RTSLayer2LogHelper);
            if (!("RTSLayer2LogHelper.instance" in ::jstatic)) {
                ::jstatic["RTSLayer2LogHelper.instance"] <- null;
                ::jstatic["RTSLayer2LogHelper.instance"] <- ::RTSLayer2LogHelper().jinit_RTSLayer2LogHelper_0();
            }
        }
        return ::jstatic["RTSLayer2LogHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::RTSLayer2LogHelper.jclinitstate[0] != 3) ::jclinit(::RTSLayer2LogHelper);
        ::jstatic["RTSLayer2LogHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RTSLayer2LogHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::RTSLayer2LogHelper.staticGet_instance();
    }
    

    function steeringUp_1(pathFindingLayerInterface) {
    }
    

    function steeringFireOrStop_1(pathFindingLayerInterface) {
    }
    

    function buildingAbove_1(pathFindingLayerInterface) {
    }
    

    function buildingChaseLeft_2(pathFindingLayerInterface, angle) {
    }
    

    function buildingChaseRight_2(pathFindingLayerInterface, angle) {
    }
    

    function buildingDown_1(pathFindingLayerInterface) {
    }
    

    function buildingChaseDown_2(pathFindingLayerInterface, angle) {
    }
    

    function buildingChaseUp_2(pathFindingLayerInterface, angle) {
    }
    

    function buildingLeft_0() {
    }
    

    function buildingRight_0() {
    }
}



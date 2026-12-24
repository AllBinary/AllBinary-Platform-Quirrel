/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

::AdvancedRTSLayerUtil <- class(::JObject) {
    static jclassname = "AdvancedRTSLayerUtil";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "AdvancedRTSLayerUtil"];

    function initFields_AdvancedRTSLayerUtil() {
    }

    function jinit_AdvancedRTSLayerUtil_0() {
        if (::AdvancedRTSLayerUtil.jclinitstate[0] != 3) ::jclinit(::AdvancedRTSLayerUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdvancedRTSLayerUtil();
        return this;
    }
    function staticGet_instance() {
        if (::AdvancedRTSLayerUtil.jclinitstate[0] != 3) {
            ::jclinit(::AdvancedRTSLayerUtil);
            if (!("AdvancedRTSLayerUtil.instance" in ::jstatic)) {
                ::jstatic["AdvancedRTSLayerUtil.instance"] <- null;
                ::jstatic["AdvancedRTSLayerUtil.instance"] <- ::AdvancedRTSLayerUtil().jinit_AdvancedRTSLayerUtil_0();
            }
        }
        return ::jstatic["AdvancedRTSLayerUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::AdvancedRTSLayerUtil.jclinitstate[0] != 3) ::jclinit(::AdvancedRTSLayerUtil);
        ::jstatic["AdvancedRTSLayerUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AdvancedRTSLayerUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AdvancedRTSLayerUtil.staticGet_instance();
    }
    

    function createFakeRTSLayerHashtable_1(baseRaceTrackGeographicMap) {
        local hashtable = ::RTSLayerUtil.getInstance_0().createFakeRTSLayerHashtable_1(baseRaceTrackGeographicMap);
        hashtable.put_2(::WorkWaypoint.staticGet_ID(), ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(50));
        return hashtable;
    }
}



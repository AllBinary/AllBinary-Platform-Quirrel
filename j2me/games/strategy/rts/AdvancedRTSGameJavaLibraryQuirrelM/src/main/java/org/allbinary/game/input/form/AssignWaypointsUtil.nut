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
// package org.allbinary.game.input.form

::AssignWaypointsUtil <- class(::JObject) {
    static jclassname = "AssignWaypointsUtil";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " ";
    static jclinitstate = [0, "AssignWaypointsUtil"];
    logUtil = null;
    WAYPOINT_EVENT = null;

    function initFields_AssignWaypointsUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.WAYPOINT_EVENT = ::RTSLayerEvent().jinit_RTSLayerEvent_1(::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER());
    }

    function jinit_AssignWaypointsUtil_0() {
        if (::AssignWaypointsUtil.jclinitstate[0] != 3) ::jclinit(::AssignWaypointsUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AssignWaypointsUtil();
        return this;
    }
    function staticGet_instance() {
        if (::AssignWaypointsUtil.jclinitstate[0] != 3) {
            ::jclinit(::AssignWaypointsUtil);
            if (!("AssignWaypointsUtil.instance" in ::jstatic)) {
                ::jstatic["AssignWaypointsUtil.instance"] <- null;
                ::jstatic["AssignWaypointsUtil.instance"] <- ::AssignWaypointsUtil().jinit_AssignWaypointsUtil_0();
            }
        }
        return ::jstatic["AssignWaypointsUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::AssignWaypointsUtil.jclinitstate[0] != 3) ::jclinit(::AssignWaypointsUtil);
        ::jstatic["AssignWaypointsUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AssignWaypointsUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AssignWaypointsUtil.staticGet_instance();
    }
    

    function set_2(unitLayer, ownerAdvancedRTSGameLayer) {
        try {
            local list = ownerAdvancedRTSGameLayer.getWaypointBehavior_0().getOwnedWaypointList_0();
            local unitWaypointBehavior = unitLayer.getWaypointBehavior_0();
            for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
                local ownedWaypointLayer = list.get_1(index);
                this.WAYPOINT_EVENT.setRtsLayer_1(ownedWaypointLayer);
                unitWaypointBehavior.onWaypointEvent_1(this.WAYPOINT_EVENT);
            }
            local waypointLayer = ::PrimaryWaypointHelper.getInstance_0().getWaypointLayer_0();
            if ((waypointLayer != ::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER())) {
                this.WAYPOINT_EVENT.setRtsLayer_1(waypointLayer);
                unitWaypointBehavior.onWaypointEvent_1(this.WAYPOINT_EVENT);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "set", e);
            } else {
                throw jcaught0;
            }
        }
    }
}



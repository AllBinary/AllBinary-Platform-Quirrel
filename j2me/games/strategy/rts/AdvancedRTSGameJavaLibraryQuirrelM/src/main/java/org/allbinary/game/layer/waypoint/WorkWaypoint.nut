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

::WorkWaypoint <- class(::Waypoint) {
    static jclassname = "WorkWaypoint";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    static jclinitstate = [0, "WorkWaypoint"];

    function initFields_WorkWaypoint() {
    }
    function staticGet_ID() {
        if (::WorkWaypoint.jclinitstate[0] != 3) {
            ::jclinit(::WorkWaypoint);
            if (!("WorkWaypoint.ID" in ::jstatic)) {
                ::jstatic["WorkWaypoint.ID"] <- null;
                ::jstatic["WorkWaypoint.ID"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(25);
            }
        }
        return ::jstatic["WorkWaypoint.ID"];
    }
    function staticSet_ID(value) {
        if (::WorkWaypoint.jclinitstate[0] != 3) ::jclinit(::WorkWaypoint);
        ::jstatic["WorkWaypoint.ID"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WorkWaypoint, ["ID"]);
    }
    

    function jinit_WorkWaypoint_1(ownerLayer) {
        if (::WorkWaypoint.jclinitstate[0] != 3) ::jclinit(::WorkWaypoint);
        ::Waypoint.jinit_Waypoint_2.call(this, ownerLayer, ::WorkSound.getInstance_0());
        this.initFields_WorkWaypoint();
        return this;
    }
    

    function visit_1_jUnitLayer_(unitLayer) {
        if ((unitLayer.getGroupInterface_0()[0] != this.ownerLayer.getGroupInterface_0()[0])) {
            return;
        }
        local size = this.getConnectedWaypointList_0().size_0();
        if ((size > 0)) {
            local occupyList = this.ownerLayer.getGeographicMapCellPositionArea_0().getOccupyingGeographicMapCellPositionList_0();
            local outOfResources = true;
            local geologicalGeographicMapCellPosition = null;
            local geologicalResource = null;
            for (local index = occupyList.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
                geologicalGeographicMapCellPosition = occupyList.get_1(index);
                geologicalResource = geologicalGeographicMapCellPosition.getGeologicalResource_0();
                if ((geologicalResource.getTotal_0() >= 1)) {
                    outOfResources = false;
                    local maxResourceLoad = ::jint(unitLayer.getMaxResourceLoad_0());
                    geologicalResource.remove_1(maxResourceLoad);
                    unitLayer.setLoad_1(maxResourceLoad);
                }
            }
            local waypointInfoHudPaintable = this.ownerLayer.getHudPaintable_0();
            if ((this.ownerLayer == waypointInfoHudPaintable.getRtsLayer_0())) {
                waypointInfoHudPaintable.updateSelectionInfo_0();
            }
            if (!outOfResources) {
                local unitWaypointBehavior = unitLayer.getWaypointBehavior_0();
                local rtsLayer = null;
                while ((this.getConnectedWaypointList_0().size_0() > 0)) {
                    rtsLayer = this.getConnectedWaypointList_0().get_1(0);
                    if (rtsLayer.isDestroyed_0()) {
                        this.getConnectedWaypointList_0().remove_1(rtsLayer);
                    } else {
                        unitWaypointBehavior.insertWaypoint_2(0, rtsLayer);
                        break;
                    }
                }
            }
        }
    }
    

    function getType_0() {
        return 2;
    }
}



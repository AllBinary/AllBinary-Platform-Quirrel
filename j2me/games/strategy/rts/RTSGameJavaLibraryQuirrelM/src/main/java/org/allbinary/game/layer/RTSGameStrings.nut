/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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

::RTSGameStrings <- class(::JObject) {
    static jclassname = "RTSGameStrings";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "RTSGameStrings"];
    DRAG_TO_SPOT = null;
    NOT_YOURS = null;
    NEW_UNIT = null;
    NEW_WAYPOINT = null;
    BUILDING = null;
    UPGRADE = null;
    DOWNGRADE = null;
    NO_MONEY = null;
    SPOT_TAKEN = null;
    BUILDING_COLLISION = null;
    STRUCTURE_TO_CLOSE = null;
    MAP_EDGE = null;
    ROAD_COLLISION = null;
    SELECT_BUILD_SPOT = null;
    BUILD_ON_PATH = null;
    DRAGGABLE = null;

    function initFields_RTSGameStrings() {
        this.DRAG_TO_SPOT = "Please Drag";
        this.NOT_YOURS = "Not Yours";
        this.NEW_UNIT = "New Unit";
        this.NEW_WAYPOINT = "New Waypoint";
        this.BUILDING = "Building";
        this.UPGRADE = "Upgrading";
        this.DOWNGRADE = "Downgrading";
        this.NO_MONEY = "Not Enough Money";
        this.SPOT_TAKEN = "Spot Taken";
        this.BUILDING_COLLISION = "Building Collision";
        this.STRUCTURE_TO_CLOSE = "Building To Close";
        this.MAP_EDGE = "Map Edge";
        this.ROAD_COLLISION = "Road Collision";
        this.SELECT_BUILD_SPOT = "Select Build Spot";
        this.BUILD_ON_PATH = "Not On Path";
        this.DRAGGABLE = "Draggable";
    }

    function jinit_RTSGameStrings_0() {
        if (::RTSGameStrings.jclinitstate[0] != 3) ::jclinit(::RTSGameStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RTSGameStrings();
        return this;
    }
    function staticGet_instance() {
        if (::RTSGameStrings.jclinitstate[0] != 3) {
            ::jclinit(::RTSGameStrings);
            if (!("RTSGameStrings.instance" in ::jstatic)) {
                ::jstatic["RTSGameStrings.instance"] <- null;
                ::jstatic["RTSGameStrings.instance"] <- ::RTSGameStrings().jinit_RTSGameStrings_0();
            }
        }
        return ::jstatic["RTSGameStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::RTSGameStrings.jclinitstate[0] != 3) ::jclinit(::RTSGameStrings);
        ::jstatic["RTSGameStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RTSGameStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::RTSGameStrings.staticGet_instance();
    }
}



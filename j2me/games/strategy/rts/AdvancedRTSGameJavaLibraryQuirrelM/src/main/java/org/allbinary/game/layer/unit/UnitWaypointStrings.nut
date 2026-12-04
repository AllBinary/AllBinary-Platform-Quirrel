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
// package org.allbinary.game.layer.unit

::UnitWaypointStrings <- class(::JObject) {
    static jclassname = "UnitWaypointStrings";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " ";
    PATHING = null;
    WANDERING = null;
    THINKING = null;
    THINKING_ABOUT_TARGET = null;
    TARGET = null;
    KILL = null;
    STOP = null;
    WAYPOINT_DESTROYED_SHORT = null;
    WAYPOINT_DESTROYED = null;
    ALL_VISITED_SHORT = null;
    ALL_VISITED = null;
    ALREADY_THERE_SHORT = null;
    ALREADY_THERE = null;
    NEXT_PATH_NODE = null;
    _ALL_VISITED_SHORT = null;
    _ALREADY_THERE_SHORT = null;
    VISITED_MOST_OF_THE_PATH = null;
    RETURNING_AS_WAYPOINT_PATH_LIST = null;

    function initFields_UnitWaypointStrings() {
        this.PATHING = "Pathing";
        this.WANDERING = "Order?";
        this.THINKING = "Thinking";
        this.THINKING_ABOUT_TARGET = "Hmmm";
        this.TARGET = "Target";
        this.KILL = "Kill!";
        this.STOP = "Stop";
        this.WAYPOINT_DESTROYED_SHORT = "Uh Oh";
        this.WAYPOINT_DESTROYED = "Waypoint Destroyed";
        this.ALL_VISITED_SHORT = "Arrived";
        this.ALL_VISITED = "All Visited";
        this.ALREADY_THERE_SHORT = "Again?";
        this.ALREADY_THERE = "Already There";
        this.NEXT_PATH_NODE = (::jstr(::CommonLabels.getInstance_0().NEXT) + " Path Node");
        this._ALL_VISITED_SHORT = " Arrived";
        this._ALREADY_THERE_SHORT = " Again?";
        this.VISITED_MOST_OF_THE_PATH = " visited most of the path";
        this.RETURNING_AS_WAYPOINT_PATH_LIST = " returning as waypointPathsList was runningWaypointPathList";
    }

    function jinit_UnitWaypointStrings_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UnitWaypointStrings();
        return this;
    }
    function staticGet_instance() {
        if (!("UnitWaypointStrings.instance" in ::jstatic)) {
            ::jstatic["UnitWaypointStrings.instance"] <- null;
            ::jstatic["UnitWaypointStrings.instance"] <- ::UnitWaypointStrings().jinit_UnitWaypointStrings_0();
        }
        return ::jstatic["UnitWaypointStrings.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["UnitWaypointStrings.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::UnitWaypointStrings.staticGet_instance();
    }
}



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
// package org.allbinary.game.layer.waypoint.event

::WaypointEventHandler <- class(::BasicEventHandler) {
    static jclassname = "WaypointEventHandler";
    static jpackage = "org.allbinary.game.layer.waypoint.event";
    static jinterfaces = " ";

    function initFields_WaypointEventHandler() {
    }
    

    function jinit_WaypointEventHandler_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_WaypointEventHandler();
        return this;
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local waypointEventListenerInterface = (eventListenerInterface);
        waypointEventListenerInterface.onWaypointEvent_1(eventObject);
    }
}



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
// package org.allbinary.game.layer.building.event

::LocalPlayerBuildingEventHandler <- class(::BasicEventHandler) {
    static jclassname = "LocalPlayerBuildingEventHandler";
    static jpackage = "org.allbinary.game.layer.building.event";
    static jinterfaces = " ";

    function initFields_LocalPlayerBuildingEventHandler() {
    }
    function staticGet_eventHandler() {
        if (!("LocalPlayerBuildingEventHandler.eventHandler" in ::jstatic)) {
            ::jstatic["LocalPlayerBuildingEventHandler.eventHandler"] <- null;
            ::jstatic["LocalPlayerBuildingEventHandler.eventHandler"] <- ::LocalPlayerBuildingEventHandler().jinit_LocalPlayerBuildingEventHandler_0();
        }
        return ::jstatic["LocalPlayerBuildingEventHandler.eventHandler"];
    }
    function staticSet_eventHandler(value) {
        ::jstatic["LocalPlayerBuildingEventHandler.eventHandler"] <- value;
        return value;
    };
    

    function jinit_LocalPlayerBuildingEventHandler_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_LocalPlayerBuildingEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::LocalPlayerBuildingEventHandler.staticGet_eventHandler();
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local buildingEventListenerInterface = (eventListenerInterface);
        buildingEventListenerInterface.onBuildingEvent_1(eventObject);
    }
}



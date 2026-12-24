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
// package org.allbinary.game.layer.building.event

::BuildingEventHandler <- class(::BasicEventHandler) {
    static jclassname = "BuildingEventHandler";
    static jpackage = "org.allbinary.game.layer.building.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "BuildingEventHandler"];

    function initFields_BuildingEventHandler() {
    }
    function staticGet_eventHandler() {
        if (::BuildingEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::BuildingEventHandler);
            if (!("BuildingEventHandler.eventHandler" in ::jstatic)) {
                ::jstatic["BuildingEventHandler.eventHandler"] <- null;
                ::jstatic["BuildingEventHandler.eventHandler"] <- ::BuildingEventHandler().jinit_BuildingEventHandler_0();
            }
        }
        return ::jstatic["BuildingEventHandler.eventHandler"];
    }
    function staticSet_eventHandler(value) {
        if (::BuildingEventHandler.jclinitstate[0] != 3) ::jclinit(::BuildingEventHandler);
        ::jstatic["BuildingEventHandler.eventHandler"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BuildingEventHandler, ["eventHandler"]);
    }
    

    function jinit_BuildingEventHandler_0() {
        if (::BuildingEventHandler.jclinitstate[0] != 3) ::jclinit(::BuildingEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_BuildingEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::BuildingEventHandler.staticGet_eventHandler();
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local buildingEventListenerInterface = (eventListenerInterface);
        buildingEventListenerInterface.onBuildingEvent_1(eventObject);
    }
}



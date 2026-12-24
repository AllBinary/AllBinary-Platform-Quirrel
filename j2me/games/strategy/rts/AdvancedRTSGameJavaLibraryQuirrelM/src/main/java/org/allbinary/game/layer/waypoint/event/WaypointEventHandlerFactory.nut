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
// package org.allbinary.game.layer.waypoint.event

::WaypointEventHandlerFactory <- class(::JObject) {
    static jclassname = "WaypointEventHandlerFactory";
    static jpackage = "org.allbinary.game.layer.waypoint.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "WaypointEventHandlerFactory"];

    function initFields_WaypointEventHandlerFactory() {
    }

    function jinit_WaypointEventHandlerFactory_0() {
        if (::WaypointEventHandlerFactory.jclinitstate[0] != 3) ::jclinit(::WaypointEventHandlerFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WaypointEventHandlerFactory();
        return this;
    }
    function staticGet_eventHandlerArray() {
        if (::WaypointEventHandlerFactory.jclinitstate[0] != 3) {
            ::jclinit(::WaypointEventHandlerFactory);
            if (!("WaypointEventHandlerFactory.eventHandlerArray" in ::jstatic)) {
                ::jstatic["WaypointEventHandlerFactory.eventHandlerArray"] <- null;
                ::jstatic["WaypointEventHandlerFactory.eventHandlerArray"] <- [::WaypointEventHandler().jinit_WaypointEventHandler_0(), ::WaypointEventHandler().jinit_WaypointEventHandler_0(), ::WaypointEventHandler().jinit_WaypointEventHandler_0(), ::WaypointEventHandler().jinit_WaypointEventHandler_0(), ::WaypointEventHandler().jinit_WaypointEventHandler_0(), ::WaypointEventHandler().jinit_WaypointEventHandler_0(), ::WaypointEventHandler().jinit_WaypointEventHandler_0(), ::WaypointEventHandler().jinit_WaypointEventHandler_0(), ::WaypointEventHandler().jinit_WaypointEventHandler_0(), ::WaypointEventHandler().jinit_WaypointEventHandler_0()];
            }
        }
        return ::jstatic["WaypointEventHandlerFactory.eventHandlerArray"];
    }
    function staticSet_eventHandlerArray(value) {
        if (::WaypointEventHandlerFactory.jclinitstate[0] != 3) ::jclinit(::WaypointEventHandlerFactory);
        ::jstatic["WaypointEventHandlerFactory.eventHandlerArray"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WaypointEventHandlerFactory, ["eventHandlerArray"]);
    }
    

    function getInstance_1(groupInterface) {
        if (::WaypointEventHandlerFactory.jclinitstate[0] != 3) ::jclinit(::WaypointEventHandlerFactory);
        local groupId = ::jint(groupInterface.getGroupId_0());
        return ::WaypointEventHandlerFactory.staticGet_eventHandlerArray()[groupId];
    }
    

    function removeAll_0() {
        if (::WaypointEventHandlerFactory.jclinitstate[0] != 3) ::jclinit(::WaypointEventHandlerFactory);
        for (local index = ::jint(::WaypointEventHandlerFactory.staticGet_eventHandlerArray().len() - 1); (index >= 0); index--) {
            ::WaypointEventHandlerFactory.staticGet_eventHandlerArray()[index].removeAllListeners_0();
        }
    }
}



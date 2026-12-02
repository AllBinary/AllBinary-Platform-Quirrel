/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.tracking

::TrackingEventHandler <- class(::BasicEventHandler) {
    static jclassname = "TrackingEventHandler";
    static jpackage = "org.allbinary.game.tracking";
    static jinterfaces = " ";

    function initFields_TrackingEventHandler() {
    }
    function staticGet_instance() {
        if (!("TrackingEventHandler.instance" in ::jstatic)) {
            ::jstatic["TrackingEventHandler.instance"] <- null;
            ::jstatic["TrackingEventHandler.instance"] <- ::TrackingEventHandler().jinit_TrackingEventHandler_0();
        }
        return ::jstatic["TrackingEventHandler.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["TrackingEventHandler.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::TrackingEventHandler.staticGet_instance();
    }
    

    function jinit_TrackingEventHandler_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_TrackingEventHandler();
        return this;
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local trackingEventListenerInterface = eventListenerInterface;
        trackingEventListenerInterface.onMovement_1(eventObject);
    }
}



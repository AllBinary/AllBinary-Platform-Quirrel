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
// package org.allbinary.game.layer.hud.event

::GameNotificationEventHandler <- class(::BasicEventHandler) {
    static jclassname = "GameNotificationEventHandler";
    static jpackage = "org.allbinary.game.layer.hud.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameNotificationEventHandler"];
    enabled = false;

    function initFields_GameNotificationEventHandler() {
        this.enabled = true;
    }
    function staticGet_instance() {
        if (::GameNotificationEventHandler.jclinitstate[0] != 3) {
            ::jclinit(::GameNotificationEventHandler);
            if (!("GameNotificationEventHandler.instance" in ::jstatic)) {
                ::jstatic["GameNotificationEventHandler.instance"] <- null;
                ::jstatic["GameNotificationEventHandler.instance"] <- ::GameNotificationEventHandler().jinit_GameNotificationEventHandler_0();
            }
        }
        return ::jstatic["GameNotificationEventHandler.instance"];
    }
    function staticSet_instance(value) {
        if (::GameNotificationEventHandler.jclinitstate[0] != 3) ::jclinit(::GameNotificationEventHandler);
        ::jstatic["GameNotificationEventHandler.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameNotificationEventHandler, ["instance"]);
    }
    

    function jinit_GameNotificationEventHandler_0() {
        if (::GameNotificationEventHandler.jclinitstate[0] != 3) ::jclinit(::GameNotificationEventHandler);
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_GameNotificationEventHandler();
        return this;
    }
    

    function removeAllListeners_0() {
        local eventListenerInterface = ::NullEventListener.staticGet_NULL_EVENT_LISTENER();
        local list = this.eventListenerInterfaceList;
        if ((list.size_0() > 0)) {
            eventListenerInterface = list.objectArray[0];
        }
        ::BasicEventHandler.removeAllListeners_0.call(this);
        if ((eventListenerInterface != ::NullEventListener.staticGet_NULL_EVENT_LISTENER())) {
            this.addListenerInterface_1(eventListenerInterface);
        }
    }
    

    function getInstance_0() {
        return ::GameNotificationEventHandler.staticGet_instance();
    }
    

    function process_2(eventObject, eventListenerInterface) {
        if (!this.enabled) {
            return;
        }
        local gameNotificationListenerInterface = eventListenerInterface;
        gameNotificationListenerInterface.onGameNotificationEvent_1(eventObject);
    }
}


